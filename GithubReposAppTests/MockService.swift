//
//  MockService.swift
//  GithubReposAppTests
//
//  Created by Keerthiraj Shetty on 22/04/26.
//

import Foundation
@testable import GithubReposApp

final class MockAPIService: ApiServiceProtocol {
    
    // Mock implementation of ApiServiceProtocol for unit testing
    // Returns predefined data without making network calls
    func fetchRepos() async throws -> [Repo] {
        print("MOck Service Called")
        
        return [
            Repo(id: 1, name: "Test Repo", description: "Mock Description")
        ]
    }
}

// Mock failure scenario
final class FailingMockAPIService: ApiServiceProtocol {
    
    func fetchRepos() async throws -> [Repo] {
        throw URLError(.badServerResponse)
    }
}
