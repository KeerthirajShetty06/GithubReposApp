//
//  ApiServiceProtocol.swift
//  GithubReposApp
//
//  Created by Keerthiraj Shetty on 23/04/26.
//

import Foundation

// Protocol abstraction for API layer
// Enables dependency injection and improves testability
protocol ApiServiceProtocol {
    func fetchRepos() async throws -> [Repo]
}
