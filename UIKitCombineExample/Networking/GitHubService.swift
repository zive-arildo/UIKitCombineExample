//
//  GitHubService.swift
//  UIKitCombineExample
//
//  Created by Arildo Junior on 22/10/25.
//

import Foundation
import Combine

final class GitHubService {
    static let shared = GitHubService()
    private init() {}

    func searchRepositories() -> AnyPublisher<SearchRepositoryResponse, Error> {
        var components = URLComponents(string: Constants.searchRepoUrl)!
        components.queryItems = [
            URLQueryItem(name: "q", value: "stars:>=0"),
            URLQueryItem(name: "sort", value: "updated"),
            URLQueryItem(name: "order", value: "desc")
        ]
        guard let url = components.url else {
            return Fail(error: URLError(.badURL)).eraseToAnyPublisher()
        }

        return URLSession.shared.dataTaskPublisher(for: URLRequest(url: url))
            .tryMap { (data, response) -> Data in
                if let http = response as? HTTPURLResponse, !(200...299).contains(http.statusCode) {
                    throw URLError(.badServerResponse)
                }
                return data
            }
            .decode(type: SearchRepositoryResponse.self, decoder: JSONDecoder())
            .receive(on: DispatchQueue.main)
            .eraseToAnyPublisher()
    }
}
