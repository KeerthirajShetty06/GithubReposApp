//
//  RepoViewModel.swift
//  GithubReposApp
//
//  Created by Keerthiraj Shetty on 22/04/26.
//

import Foundation
import Combine

// ViewModel responsible for managing UI state and business logic
// Uses dependency injection for API service to enable testing
@MainActor
class RepoViewModel: ObservableObject {
    
    @Published var repos: [Repo] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
    
    private let service: ApiServiceProtocol
    private var fetchTask: Task <Void, Never>?
    
    // Dependency Injection
    init(service: ApiServiceProtocol) {
        self.service = service
    }
    
    // Default initializer
    convenience init() {
        self.init(service: APIService())
    }
    
    // Triggered by UI
    func loadRepos() {
        fetchTask?.cancel()
        
        fetchTask = Task {
            await fetchRepos()
            fetchTask = nil
        }
    }
    
    // Async version used by unit tests
      func loadRepos() async {
          await fetchRepos()
      }
    
    // Handles API call, loading state, and error handling
    private func fetchRepos() async {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }
        
        do{
            repos = try await service.fetchRepos()
        } catch is CancellationError {
            //Ignore
        }
        catch {
            // Use error message for UI + testing
            errorMessage = "Failed to load repositories"
        }
    }
}
