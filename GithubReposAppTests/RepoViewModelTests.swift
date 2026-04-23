//
//  RepoViewModelTests.swift
//  GithubReposAppTests
//
//  Created by Keerthiraj Shetty on 22/04/26.
//

import Testing
@testable import GithubReposApp

// Unit tests for RepoViewModel using Swift Testing framework
// Validates success and failure scenarios

@MainActor
struct RepoViewModelTests {
    
    // Success Case
    @Test
    func fetchRepos_success() async {
        let viewModel = RepoViewModel(service: MockAPIService())
        
        await viewModel.loadRepos()
        
        #expect(viewModel.repos.count == 1)
        #expect(viewModel.repos.first?.name == "Test Repo")
        #expect(viewModel.errorMessage == nil)
        #expect(viewModel.isLoading == false)
    }
    
    //  Failure Case
    @Test
    func fetchRepos_failure() async {
        let viewModel = RepoViewModel(service: FailingMockAPIService())
        
        await viewModel.loadRepos()
        
        #expect(viewModel.repos.isEmpty)
        #expect(viewModel.errorMessage != nil)
        #expect(viewModel.isLoading == false)
    }
    

}
