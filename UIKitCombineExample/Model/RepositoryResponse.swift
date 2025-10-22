//
//  RepositoryResponse.swift
//  UIKitCombineExample
//
//  Created by Arildo Junior on 22/10/25.
//

import Foundation

struct RepositoryResponse: Codable, Identifiable, Equatable {
    var id: Int
    var name: String?
    var fullName: String?
    var description: String?
    var owner: OwnerResponse?
    var stargazersCount: Int?
    var forks: Int?
    var watchers: Int?
    var language: String?
    var htmlUrl: String?

    enum CodingKeys: String, CodingKey {
        case id
        case name
        case description
        case owner
        case forks
        case watchers
        case language
        case fullName = "full_name"
        case stargazersCount = "stargazers_count"
        case htmlUrl = "html_url"
    }
}
