//
//  APIService.swift
//  RijksmuseumExplorer
//
//  Created by Satoof Haj  on 2025-10-20.
//

import Foundation
import Combine

// MARK: - Custom Errors
/// Custom error types for API service
enum APIError: Error, LocalizedError {
    case invalidURL
    case networkError(Error)
    case invalidResponse
    case decodingError(Error)
    
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid URL configuration"
        case .networkError(let error):
            return "Network error: \(error.localizedDescription)"
        case .invalidResponse:
            return "Invalid response from server"
        case .decodingError(let error):
            return "Data decoding error: \(error.localizedDescription)"
        }
    }
}

// MARK: - API Service
/// Handles all network requests to Rijksmuseum API
class RijksmuseumAPIService {
    private let baseURL = "https://www.rijksmuseum.nl/api"
    private let apiKey = "0fiuZFh4" // Rijksmuseum's public demo key
    private let session = URLSession.shared
    
    // MARK: - Fetch Featured Art Objects
    /// Fetches featured art objects from the API
    func fetchFeaturedArtObjects() -> AnyPublisher<[ArtObject], APIError> {
        let urlString = "\(baseURL)/en/collection?key=\(apiKey)&ps=50&imgonly=true"
        
        guard let url = URL(string: urlString) else {
            return Fail(error: APIError.invalidURL).eraseToAnyPublisher()
        }
        
        return session.dataTaskPublisher(for: url)
            .mapError { APIError.networkError($0) }
            .flatMap { data, response -> AnyPublisher<[ArtObject], APIError> in
                guard let httpResponse = response as? HTTPURLResponse,
                      (200...299).contains(httpResponse.statusCode) else {
                    return Fail(error: APIError.invalidResponse).eraseToAnyPublisher()
                }
                
                return Just(data)
                    .decode(type: RijksmuseumResponse.self, decoder: JSONDecoder())
                    .mapError { APIError.decodingError($0) }
                    .map { $0.artObjects }
                    .eraseToAnyPublisher()
            }
            .eraseToAnyPublisher()
    }
    
    // MARK: - Search Art Objects
    /// Searches art objects based on query
    func searchArtObjects(query: String) -> AnyPublisher<[ArtObject], APIError> {
        let encodedQuery = query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? query
        let urlString = "\(baseURL)/en/collection?key=\(apiKey)&q=\(encodedQuery)&ps=50&imgonly=true"
        
        guard let url = URL(string: urlString) else {
            return Fail(error: APIError.invalidURL).eraseToAnyPublisher()
        }
        
        return session.dataTaskPublisher(for: url)
            .mapError { APIError.networkError($0) }
            .flatMap { data, response -> AnyPublisher<[ArtObject], APIError> in
                guard let httpResponse = response as? HTTPURLResponse,
                      (200...299).contains(httpResponse.statusCode) else {
                    return Fail(error: APIError.invalidResponse).eraseToAnyPublisher()
                }
                
                return Just(data)
                    .decode(type: RijksmuseumResponse.self, decoder: JSONDecoder())
                    .mapError { APIError.decodingError($0) }
                    .map { $0.artObjects }
                    .eraseToAnyPublisher()
            }
            .eraseToAnyPublisher()
    }
}
