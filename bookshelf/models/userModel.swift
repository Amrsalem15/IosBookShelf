//
//  userModel.swift
//  bookshelf
//
//  Created by amr salem helmy on 07/08/2025.
//

import Foundation

struct User: Codable {
    let id = UUID()
    let username: String
    let password: String
    let avatar: String?
}



