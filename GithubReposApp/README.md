//
//  Untitled.swift
//  GithubReposApp
//
//  Created by Keerthiraj Shetty on 23/04/26.
//

# Github Repositories App (iOS)

## Overview

A simple iOS application built using SwiftUI that fetches and displays public repositories from the GitHub Square organization.

The project focuses on clean structure, asynchronous data handling, and testability.

---

## Architecture

The app follows a simple MVVM (Model-View-ViewModel) architecture with a service layer.

* Model → 'Repo'
* View → SwiftUI UI (`ContentView`)
* ViewModel → State & business logic (`RepoViewModel`)
* Service → API handling (`APIService`)

### Key Decisions

* Used protocol-based dependency injection for testability
* Kept architecture lightweight and easy to understand
* Avoided over-engineering given the scope

---

## Technologies

* Swift
* SwiftUI
* MVVM
* Swift Concurrency (`async/await`)
* Swift Testing (Unit Tests)
* XCTest (UI Tests)

---

## 🌐 API

https://api.github.com/orgs/square/repos

---

## Features

* Fetch and display GitHub repositories
* Loading indicator during API calls
* Error handling with retry option
* Simple and responsive UI

---

## Testing

### Unit Tests (Swift Testing)

* Validates successful data fetch
* Validates error handling
* Uses mock services via dependency injection
* Async tests implemented without delays (deterministic execution)

### UI Tests (XCTest)

* Verifies app launch and navigation title

> UI tests avoid API-dependent assertions to keep them stable.

---

## Limitations

* Uses live API without caching
* No pagination for large datasets

---

##Future Improvements

* Add pagination / infinite scrolling
* Introduce caching layer
* Add repository detail screen
* Mock API for UI tests

---

## ▶️ How to Run

1. Clone the repository
2. Open in Xcode
3. Run the app on simulator
