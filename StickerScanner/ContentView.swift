//
//  ContentView.swift
//  StickerScanner
//
//  Created by Antonio on 6/13/25.
//

import SwiftUI

struct ContentView: View {
    @State private var selectedTab: Tab = .camera

    enum Tab {
        case camera, stickers
    }

    var body: some View {
        ZStack(alignment: .bottom) {
            if selectedTab == .camera {
                CameraScannerView()
            } else {
                StickerCollectionView()
            }

            CustomTabBar(selectedTab: $selectedTab)
        }
        .ignoresSafeArea(edges: .bottom)
    }
}

