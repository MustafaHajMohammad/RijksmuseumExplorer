//
//  ViewModel.swift
//  RijksmuseumExplorer
//
//  Created by Satoof Haj  on 2025-10-20.
//

import Foundation
import Combine

// MARK: - Art Objects ViewModel
/// Manages the state and business logic for art objects data
class ArtObjectsViewModel: ObservableObject {
    @Published var artObjects: [ArtObject] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let apiService = RijksmuseumAPIService()
    private var cancellables = Set<AnyCancellable>()
    
    // MARK: - Fetch Featured Art Objects
    /// Fetches featured art objects from the API
    func fetchFeaturedArtObjects() {
        isLoading = true
        errorMessage = nil
        
        apiService.fetchFeaturedArtObjects()
            .receive(on: DispatchQueue.main)
            .sink { [weak self] completion in
                self?.isLoading = false
                if case .failure(let error) = completion {
                    self?.errorMessage = error.localizedDescription
                }
            } receiveValue: { [weak self] artObjects in
                self?.artObjects = artObjects
            }
            .store(in: &cancellables)
    }
    
    // MARK: - Search Art Objects
    /// Searches art objects based on query string
    /// - Parameter query: Search term for artworks
    func searchArtObjects(query: String) {
        guard !query.trimmingCharacters(in: .whitespaces).isEmpty else {
            fetchFeaturedArtObjects()
            return
        }
        
        isLoading = true
        errorMessage = nil
        
        apiService.searchArtObjects(query: query)
            .receive(on: DispatchQueue.main)
            .sink { [weak self] completion in
                self?.isLoading = false
                if case .failure(let error) = completion {
                    self?.errorMessage = error.localizedDescription
                }
            } receiveValue: { [weak self] artObjects in
                self?.artObjects = artObjects
            }
            .store(in: &cancellables)
    }
}
