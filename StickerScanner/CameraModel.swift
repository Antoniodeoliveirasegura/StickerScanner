//
//  CameraModel.swift
//  StickerScanner
//
//  Created by Antonio on 6/13/25.
//


import AVFoundation
import Vision
import UIKit

class CameraModel: NSObject, ObservableObject, AVCaptureVideoDataOutputSampleBufferDelegate {
    let session = AVCaptureSession()
    private let output = AVCaptureVideoDataOutput()
    private let context = CIContext()
    private var lastCaptureTime: Date = .distantPast
    private let cooldown: TimeInterval = 3

    func configure() {
        session.beginConfiguration()
        guard let device = AVCaptureDevice.default(for: .video),
              let input = try? AVCaptureDeviceInput(device: device),
              session.canAddInput(input) else { return }

        session.addInput(input)
        
        print("📷 Camera configuration running...")

        output.setSampleBufferDelegate(self, queue: DispatchQueue(label: "videoQueue"))
        output.alwaysDiscardsLateVideoFrames = true
        if session.canAddOutput(output) {
            session.addOutput(output)
        }

        session.commitConfiguration()
        session.startRunning()
    }

    func captureOutput(_ output: AVCaptureOutput, didOutput sampleBuffer: CMSampleBuffer, from connection: AVCaptureConnection) {
        guard let pixelBuffer = CMSampleBufferGetImageBuffer(sampleBuffer) else { return }

        let request = VNDetectRectanglesRequest { [weak self] request, error in
            guard let self = self,
                  let results = request.results as? [VNRectangleObservation],
                  let _ = results.first else { return }

            if Date().timeIntervalSince(self.lastCaptureTime) < self.cooldown { return }
            self.lastCaptureTime = Date()

            let ciImage = CIImage(cvImageBuffer: pixelBuffer)
            guard let cgImage = self.context.createCGImage(ciImage, from: ciImage.extent) else { return }
            
            print("📷 Camera configuration running...")
            
            let uiImage = UIImage(cgImage: cgImage)
            StickerCaptureStore.shared.addSticker(uiImage)
        }

        request.maximumObservations = 1
        request.minimumConfidence = 0.8
        request.minimumAspectRatio = 0.5

        let handler = VNImageRequestHandler(cvPixelBuffer: pixelBuffer, orientation: .up, options: [:])
        try? handler.perform([request])
    }
}

