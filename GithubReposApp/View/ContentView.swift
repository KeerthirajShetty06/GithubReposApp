//
//  ContentView.swift
//  GithubReposApp
//
//  Created by Keerthiraj Shetty on 22/04/26.
//

import SwiftUI

// Main UI displaying list of repositories
// Observes RepoViewModel for state updates
struct ContentView: View {
    
    @StateObject private var repoViewModel = RepoViewModel()
    
    var body: some View {
        NavigationView {
            VStack {
                
                // Loading State
                if repoViewModel.isLoading {
                    ProgressView("Loading ...")
                    
                // Error State
                } else if let error = repoViewModel.errorMessage {
                    VStack(spacing: 12) {
                        Text(error).foregroundColor(.red)
                        Button("Retry") {
                            repoViewModel.loadRepos()
                        }
                    }
                //Success State
                } else {
                    List(repoViewModel.repos) { repo in
                        VStack(alignment: .leading) {
                            Text(repo.name).font(.headline)
                            Text(repo.description ?? "No description available").foregroundColor(.gray)
                        }
                    }
                }
            }.navigationTitle("Square Repos")
        }
        .task {
            repoViewModel.loadRepos()
        }
    }
}

#Preview {
    ContentView()
}
