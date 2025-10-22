//
//  OwnerResponse.swift
//  UIKitCombineExample
//
//  Created by Arildo Junior on 22/10/25.
//

import Foundation

struct OwnerResponse: Codable, Equatable {
    var id: Int
    var login: String?
    var avatarUrl: String?

    enum CodingKeys: String, CodingKey {
        case id
        case login
        case avatarUrl = "avatar_url"
    }
}
