//
//  DetailViewController.swift
//  UIKitCombineExample
//
//  Created by Arildo Junior on 22/10/25.
//

import UIKit
import Combine

class DetailViewController: UIViewController {
    private let repo: RepositoryResponse

    private let avatarImageView = UIImageView()
    private let nameLabel = UILabel()
    private let ownerLabel = UILabel()
    private let descriptionLabel = UILabel()
    private let metaLabel = UILabel()
    private let openButton = UIButton(type: .system)
    private var imageCancellable: AnyCancellable?

    init(repo: RepositoryResponse) {
        self.repo = repo
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }

    deinit {
        imageCancellable?.cancel()
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        title = repo.name ?? repo.fullName ?? "Repository"
        setupViews()
        configure()
    }

    private func setupViews() {
        avatarImageView.translatesAutoresizingMaskIntoConstraints = false
        avatarImageView.layer.cornerRadius = 36
        avatarImageView.clipsToBounds = true
        avatarImageView.contentMode = .scaleAspectFill
        avatarImageView.widthAnchor.constraint(equalToConstant: 72).isActive = true
        avatarImageView.heightAnchor.constraint(equalToConstant: 72).isActive = true

        nameLabel.translatesAutoresizingMaskIntoConstraints = false
        nameLabel.font = UIFont.preferredFont(forTextStyle: .title2)
        nameLabel.font = UIFont.systemFont(ofSize: 20, weight: .semibold)

        ownerLabel.translatesAutoresizingMaskIntoConstraints = false
        ownerLabel.font = UIFont.preferredFont(forTextStyle: .subheadline)
        ownerLabel.textColor = .secondaryLabel

        descriptionLabel.translatesAutoresizingMaskIntoConstraints = false
        descriptionLabel.numberOfLines = 0

        metaLabel.translatesAutoresizingMaskIntoConstraints = false
        metaLabel.font = UIFont.preferredFont(forTextStyle: .subheadline)
        metaLabel.textColor = .secondaryLabel

        openButton.translatesAutoresizingMaskIntoConstraints = false
        openButton.setTitle("Open in GitHub", for: .normal)
        openButton.addTarget(self, action: #selector(openTapped), for: .touchUpInside)

        let topStack = UIStackView(arrangedSubviews: [avatarImageView, UIStackView(arrangedSubviews: [nameLabel, ownerLabel])])
        topStack.axis = .horizontal
        topStack.spacing = 12
        topStack.alignment = .center
        topStack.translatesAutoresizingMaskIntoConstraints = false

        let v = UIStackView(arrangedSubviews: [topStack, descriptionLabel, metaLabel, openButton])
        v.axis = .vertical
        v.spacing = 12
        v.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(v)
        NSLayoutConstraint.activate([
            v.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            v.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            v.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16)
        ])
    }

    private func configure() {
        nameLabel.text = repo.name ?? repo.fullName
        ownerLabel.text = repo.owner?.login
        descriptionLabel.text = repo.description
        metaLabel.text = "★ \(repo.stargazersCount ?? 0) • Forks: \(repo.forks ?? 0) • Watchers: \(repo.watchers ?? 0)"

        if let avatar = repo.owner?.avatarUrl, let url = URL(string: avatar) {
            imageCancellable = ImageLoader.shared.imagePublisher(from: url)
                .sink { [weak self] image in
                    self?.avatarImageView.image = image ?? UIImage(systemName: "person.crop.circle")
                }
        } else {
            avatarImageView.image = UIImage(systemName: "person.crop.circle")
        }
    }

    @objc private func openTapped() {
        guard let html = repo.htmlUrl, let url = URL(string: html) else { return }
        UIApplication.shared.open(url)
    }
}
