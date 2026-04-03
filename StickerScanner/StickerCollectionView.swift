//
//  StickerCollectionView.swift
//  StickerScanner
//
//  Created by Antonio on 6/13/25.
//


import SwiftUI

struct StickerCollectionView: View {
    var body: some View {
        VStack(alignment: .leading) {
            Text("My Stickers")
                .font(.title)
                .bold()
                .padding()

            List {
                ForEach(1..<11) { i in
                    HStack {
                        Text("Sticker #\(i)")
                        Spacer()
                        Text("Owned")
                            .foregroundColor(.green)
                    }
                }
            }
        }
    }
}
