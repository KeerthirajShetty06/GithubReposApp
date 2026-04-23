//
//  APIService.swift
//  GithubReposApp
//
//  Created by Keerthiraj Shetty on 22/04/26.
//

import Foundation

// Concrete implementation of ApiServiceProtocol
// Responsible for making network requests and decoding response
class APIService: ApiServiceProtocol {
    
    func fetchRepos() async throws -> [Repo] {
        
        // Validate URL
        guard let url = URL(string: "https://api.github.com/orgs/square/repos") else {
            throw URLError(.badURL)
        }
        
        // Configure request (optional timeout for better control)
        var request = URLRequest(url: url)
        request.timeoutInterval = 10
        
        // Perform network request
        let (data, response) = try await URLSession.shared.data(for: request)
        
        // Validate HTTP response
        guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }
        
        // Decode JSON into Repo model
        let repos = try JSONDecoder().decode([Repo].self, from: data)
        return repos
    }
}
