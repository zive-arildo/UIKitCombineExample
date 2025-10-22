//
//  RepositoryCell.swift
//  UIKitCombineExample
//
//  Created by Arildo Junior on 22/10/25.
//

import UIKit
import Combine

class RepositoryCell: UITableViewCell {
    static let reuseIdentifier = "RepositoryCell"

    private let avatarImageView = UIImageView()
    private let titleLabel = UILabel()
    private let descriptionLabel = UILabel()
    private let metaLabel = UILabel()

    private var cancellable: AnyCancellable?

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupViews()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupViews()
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        avatarImageView.image = nil
        cancellable?.cancel()
        cancellable = nil
    }

    private func setupViews() {
        avatarImageView.translatesAutoresizingMaskIntoConstraints = false
        avatarImageView.layer.cornerRadius = 22
        avatarImageView.clipsToBounds = true
        avatarImageView.contentMode = .scaleAspectFill
        avatarImageView.widthAnchor.constraint(equalToConstant: 44).isActive = true
        avatarImageView.heightAnchor.constraint(equalToConstant: 44).isActive = true

        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.font = UIFont.preferredFont(forTextStyle: .headline)

        descriptionLabel.translatesAutoresizingMaskIntoConstraints = false
        descriptionLabel.font = UIFont.preferredFont(forTextStyle: .subheadline)
        descriptionLabel.textColor = .secondaryLabel
        descriptionLabel.numberOfLines = 2

        metaLabel.translatesAutoresizingMaskIntoConstraints = false
        metaLabel.font = UIFont.preferredFont(forTextStyle: .caption1)
        metaLabel.textColor = .secondaryLabel

        let stack = UIStackView(arrangedSubviews: [titleLabel, descriptionLabel, metaLabel])
        stack.axis = .vertical
        stack.spacing = 6
        stack.translatesAutoresizingMaskIntoConstraints = false

        let container = UIStackView(arrangedSubviews: [avatarImageView, stack])
        container.axis = .horizontal
        container.spacing = 12
        container.alignment = .top
        container.translatesAutoresizingMaskIntoConstraints = false

        contentView.addSubview(container)

        NSLayoutConstraint.activate([
            container.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            container.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            container.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            container.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8)
        ])
    }

    func configure(with repo: RepositoryResponse) {
        titleLabel.text = repo.name ?? repo.fullName ?? "Unknown"
        descriptionLabel.text = repo.description
        metaLabel.text = "★ \(repo.stargazersCount ?? 0) • \(repo.language ?? "—")"

        if let avatar = repo.owner?.avatarUrl, let url = URL(string: avatar) {
            cancellable = ImageLoader.shared.imagePublisher(from: url)
                .sink { [weak self] image in
                    self?.avatarImageView.image = image ?? UIImage(systemName: "person.crop.circle")
                }
        } else {
            avatarImageView.image = UIImage(systemName: "person.crop.circle")
        }
    }
}
