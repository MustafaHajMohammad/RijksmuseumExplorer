//
//  ArtObjectDetailView.swift
//  RijksmuseumExplorer
//
//  Created by Satoof Haj  on 2025-10-20.
//

import SwiftUI

// MARK: - Art Object Detail View
/// Detailed view for individual art objects
struct ArtObjectDetailView: View {
    let artObject: ArtObject
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                // MARK: - Artwork Image
                if let imageURL = artObject.webImage?.safeURL {
                    AsyncImage(url: imageURL) { phase in
                        switch phase {
                        case .empty:
                            ProgressView()
                                .frame(height: 300)
                        case .success(let image):
                            image
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .cornerRadius(12)
                        case .failure:
                            Image(systemName: "photo")
                                .font(.largeTitle)
                                .frame(height: 300)
                                .background(Color.gray.opacity(0.3))
                                .cornerRadius(12)
                        @unknown default:
                            EmptyView()
                        }
                    }
                }
                
                // MARK: - Artwork Details
                VStack(alignment: .leading, spacing: 12) {
                    Text(artObject.displayTitle)
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    Text("By \(artObject.displayMaker)")
                        .font(.title3)
                        .foregroundColor(.secondary)
                    
                    if let date = artObject.dating?.presentingDate {
                        HStack {
                            Image(systemName: "calendar")
                            Text("Date: \(date)")
                        }
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    }
                    
                    HStack {
                        Image(systemName: "number")
                        Text("Object Number: \(artObject.objectNumber)")
                    }
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                }
                .padding(.horizontal)
                
                Spacer()
            }
        }
        .navigationTitle("Artwork Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}
