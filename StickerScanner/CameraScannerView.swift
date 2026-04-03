//
//  CameraScannerView.swift
//  StickerScanner
//
//  Created by Antonio on 6/13/25.
//

import UIKit
import SwiftUI
import AVFoundation
import Vision

struct CameraScannerView: View {
    @StateObject private var cameraModel = CameraModel()
    @State private var showReview = false

    var body: some View {
        ZStack {
            CameraPreview(session: cameraModel.session)
                .ignoresSafeArea(edges: .all)

            VStack {
                Spacer()

                Button(action: {
                    showReview = true
                }) {
                    Text("Done")
                        .font(.headline)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                        .padding(.horizontal)
                }
                .padding(.bottom, 120) // or try 100–140 to taste
            }
        }
        .onAppear {
            cameraModel.configure()
        }
        .sheet(isPresented: $showReview) {
            ReviewCapturedView()
        }
    }
}
