//
//  Model.swift
//  RijksmuseumExplorer
//
//  Created by Satoof Haj  on 2025-10-20.
//

import Foundation

// MARK: - API Response Models
/// Main response model from Rijksmuseum API
struct RijksmuseumResponse: Codable {
    let count: Int
    let artObjects: [ArtObject]
    
    enum CodingKeys: String, CodingKey {
        case count
        case artObjects = "artObjects"
    }
}

// MARK: - Art Object Model
/// Represents a single art object from the museum collection
struct ArtObject: Codable, Identifiable {
    let id: String
    let objectNumber: String
    let title: String
    let principalOrFirstMaker: String
    let webImage: WebImage?
    let headerImage: HeaderImage?
    let dating: Dating?
    
    // MARK: - Computed Properties
    var displayTitle: String {
        title.isEmpty ? "Untitled" : title
    }
    
    var displayMaker: String {
        principalOrFirstMaker.isEmpty ? "Unknown Artist" : principalOrFirstMaker
    }
}

// MARK: - Image Models
/// Model for web image data
struct WebImage: Codable {
    let url: String?
    let width: Int
    let height: Int
    
    // MARK: - Computed Property for Safe URL
    var safeURL: URL? {
        guard let urlString = url else { return nil }
        return URL(string: urlString)
    }
}

/// Model for header image data
struct HeaderImage: Codable {
    let url: String?
    let width: Int
    let height: Int
}

/// Model for dating information
struct Dating: Codable {
    let presentingDate: String?
}
