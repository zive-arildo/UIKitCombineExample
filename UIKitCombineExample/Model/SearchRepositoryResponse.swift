//
//  SearchRepositoryResponse.swift
//  UIKitCombineExample
//
//  Created by Arildo Junior on 22/10/25.
//

import Foundation

struct SearchRepositoryResponse: Codable {
    var totalCount: Int?
    var incompleteResults: Bool?
    var items: [RepositoryResponse]?

    enum CodingKeys: String, CodingKey {
        case items
        case totalCount = "total_count"
        case incompleteResults = "incomplete_results"
    }
}
