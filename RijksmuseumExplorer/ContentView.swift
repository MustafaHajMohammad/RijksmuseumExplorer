//
//  ContentView.swift
//  RijksmuseumExplorer
//
//  Created by Satoof Haj  on 2025-10-20.
//

import SwiftUI
// MARK: - Main Content View
/// The main view of the Rijksmuseum Explorer app
/// Displays a list of art objects and allows searching
struct ContentView: View {
    @StateObject private var viewModel = ArtObjectsViewModel()
    @State private var searchText = ""
    
    var body: some View {
        NavigationView {
            VStack {
                // MARK: - Search Bar
                SearchBar(text: $searchText, onSearch: {
                    viewModel.searchArtObjects(query: searchText)
                })
                
                // MARK: - Content Display
                if viewModel.isLoading {
                    LoadingView()
                } else if let error = viewModel.errorMessage {
                    ErrorView(error: error, retryAction: {
                        viewModel.fetchFeaturedArtObjects()
                    })
                } else {
                    ArtObjectsListView(artObjects: viewModel.artObjects)
                }
            }
            .navigationTitle("Rijksmuseum")
            .onAppear {
                // MARK: - Initial Data Fetch
                viewModel.fetchFeaturedArtObjects()
            }
        }
    }
}

// MARK: - Search Bar Component
/// Custom search bar for querying art objects
struct SearchBar: View {
    @Binding var text: String
    let onSearch: () -> Void
    
    var body: some View {
        HStack {
            TextField("Search artworks...", text: $text)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .onSubmit(onSearch)
            
            Button(action: onSearch) {
                Image(systemName: "magnifyingglass")
            }
        }
        .padding()
    }
}

// MARK: - Loading View
/// Displays a loading indicator while fetching data
struct LoadingView: View {
    var body: some View {
        VStack {
            ProgressView("Loading artworks...")
                .progressViewStyle(CircularProgressViewStyle())
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

// MARK: - Error View
/// Displays error messages and retry option
struct ErrorView: View {
    let error: String
    let retryAction: () -> Void
    
    var body: some View {
        VStack {
            Image(systemName: "exclamationmark.triangle")
                .font(.largeTitle)
                .foregroundColor(.orange)
            Text("Error loading data")
                .font(.headline)
            Text(error)
                .font(.caption)
                .multilineTextAlignment(.center)
                .padding()
            
            Button("Retry", action: retryAction)
                .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}
