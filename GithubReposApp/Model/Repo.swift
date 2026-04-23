//
//  Repo.swift
//  GithubReposApp
//
//  Created by Keerthiraj Shetty on 22/04/26.
//

import Foundation

// Model representing a GitHub repository
// Conforms to Codable for API decoding and Identifiable for SwiftUI List

struct Repo: Codable, Identifiable {
    let id : Int
    let name : String
    let description : String?
}
