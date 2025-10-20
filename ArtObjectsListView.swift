//
//  ArtObjectsListView.swift
//  RijksmuseumExplorer
//
//  Created by Satoof Haj  on 2025-10-20.
//

import SwiftUI

// MARK: - Art Objects List View
/// Displays a scrollable list of art objects
struct ArtObjectsListView: View {
    let artObjects: [ArtObject]
    
    var body: some View {
        ScrollView {
            LazyVStack(spacing: 16) {
                ForEach(artObjects) { artObject in
                    NavigationLink(destination: ArtObjectDetailView(artObject: artObject)) {
                        ArtObjectRow(artObject: artObject)
                    }
                    .buttonStyle(PlainButtonStyle())
                }
            }
            .padding()
        }
    }
}

// MARK: - Art Object Row
/// Individual row view for each art object
struct ArtObjectRow: View {
    let artObject: ArtObject
    
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            // MARK: - Artwork Image
            if let imageURL = artObject.webImage?.safeURL {
                AsyncImage(url: imageURL) { phase in
                    switch phase {
                    case .empty:
                        ProgressView()
                            .frame(width: 80, height: 80)
                    case .success(let image):
                        image
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .frame(width: 80, height: 80)
                            .cornerRadius(8)
                    case .failure:
                        Image(systemName: "photo")
                            .frame(width: 80, height: 80)
                            .background(Color.gray.opacity(0.3))
                            .cornerRadius(8)
                    @unknown default:
                        EmptyView()
                    }
                }
            } else {
                // MARK: - Placeholder Image
                Image(systemName: "photo")
                    .frame(width: 80, height: 80)
                    .background(Color.gray.opacity(0.3))
                    .cornerRadius(8)
            }
            
            // MARK: - Artwork Details
            VStack(alignment: .leading, spacing: 4) {
                Text(artObject.displayTitle)
                    .font(.headline)
                    .lineLimit(2)
                
                Text(artObject.displayMaker)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                
                if let date = artObject.dating?.presentingDate {
                    Text(date)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            
            Spacer()
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: .gray.opacity(0.2), radius: 3, x: 0, y: 1)
    }
}
