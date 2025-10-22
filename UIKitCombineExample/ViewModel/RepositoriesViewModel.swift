//
//  RepositoriesViewModel.swift
//  UIKitCombineExample
//
//  Created by Arildo Junior on 22/10/25.
//

import Foundation
import Combine

final class RepositoriesViewModel {
    @Published private(set) var repositories: [RepositoryResponse] = []
    @Published private(set) var loadingState: LoadingState = .loading

    private var cancellables = Set<AnyCancellable>()
    private let service: GitHubService

    init(service: GitHubService = .shared) {
        self.service = service
        fetch()
    }

    func fetch() {
        loadingState = .loading
        service.searchRepositories()
            .sink(receiveCompletion: { [weak self] completion in
                switch completion {
                case .finished:
                    break
                case .failure(let error):
                    print("Fetch error: \(error)")
                    self?.loadingState = .failed
                }
            }, receiveValue: { [weak self] response in
                self?.repositories = response.items ?? []
                self?.loadingState = .success
            })
            .store(in: &cancellables)
    }

    func refresh() {
        // cancel existing and fetch again
        cancellables.removeAll()
        fetch()
    }
}
