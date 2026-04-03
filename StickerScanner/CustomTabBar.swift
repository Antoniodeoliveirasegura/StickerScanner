//
//  CustomTabBar.swift
//  StickerScanner
//
//  Created by Antonio on 6/13/25.
//


import SwiftUI

struct CustomTabBar: View {
    @Binding var selectedTab: ContentView.Tab

    var body: some View {
        HStack {
            Spacer()
            Button {
                selectedTab = .camera
            } label: {
                VStack {
                    Text("📷").font(.system(size: 24))
                    Text("Scan").font(.caption)
                }
            }
            .foregroundColor(selectedTab == .camera ? .white : .gray)

            Spacer()

            Button {
                selectedTab = .stickers
            } label: {
                VStack {
                    Text("📒").font(.system(size: 24))
                    Text("My Stickers").font(.caption)
                }
            }
            .foregroundColor(selectedTab == .stickers ? .white : .gray)
            Spacer()
        }
        .padding()
        .background(Color.black.opacity(0.9))
        .cornerRadius(20)
        .padding(.horizontal, 20)
        .padding(.bottom, 10)
    }
}
