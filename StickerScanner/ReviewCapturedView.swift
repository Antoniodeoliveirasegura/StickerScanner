//
//  ReviewCapturedView.swift
//  StickerScanner
//
//  Created by Antonio on 6/13/25.
//

import SwiftUI

struct ReviewCapturedView: View {
    @ObservedObject var store = StickerCaptureStore.shared

    var body: some View {
        NavigationView {
            VStack {
                if store.capturedStickers.isEmpty {
                    Text("No stickers captured.")
                        .foregroundColor(.gray)
                        .padding()
                } else {
                    ScrollView {
                        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
                            ForEach(Array(store.capturedStickers.enumerated()), id: \.offset) { index, image in
                                VStack {
                                    Image(uiImage: image)
                                        .resizable()
                                        .scaledToFit()
                                        .frame(height: 120)
                                        .cornerRadius(8)

                                    TextField("Sticker #", text: Binding(
                                        get: {
                                            if index < store.detectedNumbers.count {
                                                return store.detectedNumbers[index]
                                            } else {
                                                return ""
                                            }
                                        },
                                        set: { newValue in
                                            if index < store.detectedNumbers.count {
                                                store.detectedNumbers[index] = newValue
                                            } else {
                                                store.detectedNumbers.append(newValue)
                                            }
                                        }
                                    ))
                                    .textFieldStyle(RoundedBorderTextFieldStyle())
                                    .keyboardType(.numberPad)
                                }
                            }
                        }
                        .padding()
                    }
                }

                Button("Submit") {
                    CollectionUpdater.shared.updateOwnedStickers(numbers: store.detectedNumbers)
                    store.reset()
                    // TODO: Call OCR or update CSV here
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color.green)
                .foregroundColor(.white)
                .cornerRadius(12)
                .padding(.horizontal)
            }
            .navigationTitle("Review Stickers")
        }
    }
}
