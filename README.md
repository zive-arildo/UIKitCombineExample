# UIKitCombineExample

A UIKit + Combine sample app that fetches and displays GitHub repositories using the GitHub Search API. This repository contains a standalone UIKit implementation that demonstrates Combine-based networking, programmatic UIKit views and view controllers, and simple image caching.

## Features
- Fetch repositories from the GitHub Search API using Combine.
- Pull-to-refresh with `UIRefreshControl`.
- Loading, empty and error UI states.
- Tappable rows that navigate to a `DetailViewController` showing repository details.
- Owner avatar images with a simple `ImageLoader` and `NSCache`.
- Safe optional handling and basic error handling.

## Project structure
- `UIKitCombineExample/` (source files)
  - `AppDelegate.swift` — programmatic app entry point (or use `SceneDelegate.swift` if your project uses scenes)
  - `SceneDelegate.swift` — optional scene-based wiring
  - `Constants.swift` — API base URL and search endpoint
  - `Model/`
    - `SearchRepositoryResponse.swift` — top-level search response model
    - `RepositoryResponse.swift` — repository model
    - `OwnerResponse.swift` — owner model
    - `LoadingState.swift` — loading state enum
  - `Networking/`
    - `GitHubService.swift` — Combine-based network service using `URLSession.DataTaskPublisher`
  - `ViewModel/`
    - `RepositoriesViewModel.swift` — exposes `@Published` repositories + loadingState and coordinates fetching
  - `Views/`
    - `RepositoriesViewController.swift` — list UI, pull-to-refresh, error/loading handling
    - `RepositoryCell.swift` — table cell with avatar, title, meta
    - `DetailViewController.swift` — detail screen (avatar, description, stats, open link)
    - `ImageLoader.swift` — simple image publisher + `NSCache`

## Requirements
- Xcode 12+ (Combine requires iOS 13+, but use newer Xcode for improved tooling)
- iOS 13+ (Combine and programmatic scene lifecycle support)
- Swift 5.3+ recommended
