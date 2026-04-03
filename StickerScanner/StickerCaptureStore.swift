//
//  StickerCaptureStore.swift
//  StickerScanner
//
//  Created by Antonio on 6/13/25.
//


import SwiftUI

class StickerCaptureStore: ObservableObject {
    static let shared = StickerCaptureStore()

    @Published var capturedStickers: [UIImage] = []
    @Published var detectedNumbers: [String] = []

    private init() {
    }

    func addSticker(_ image: UIImage) {
        DispatchQueue.main.async {
            self.capturedStickers.append(image)
        }
    }

    func reset() {
        capturedStickers.removeAll()
        detectedNumbers.removeAll()
    }
}
