# StickerScanner

An iOS app for scanning and tracking your sticker collection. Built with SwiftUI and AVFoundation.

## Features

- **Camera Scanner** — capture stickers using your phone's camera with a live preview
- **Review & Confirm** — review captured sticker images before adding them to your collection
- **Sticker Collection View** — browse all your scanned stickers in a grid layout
- **Custom Tab Bar** — smooth navigation between scanner and collection views
- **Persistent Storage** — sticker captures are stored locally via `StickerCaptureStore`

## Tech Stack

- SwiftUI
- AVFoundation (camera access)
- Xcode 15+, iOS 17+

## Getting Started

1. Clone the repo
2. Open `StickerScanner.xcodeproj` in Xcode
3. Select your target device or simulator
4. Build & run (`Cmd+R`)

> Camera access is required. Make sure to allow camera permissions when prompted.

## Project Structure

```
StickerScanner/
├── StickerScannerApp.swift       # App entry point
├── ContentView.swift             # Root view with tab routing
├── CameraScannerView.swift       # Main scanning screen
├── CameraModel.swift             # AVFoundation camera logic
├── CameraPreview.swift           # UIViewRepresentable camera preview
├── ReviewCapturedView.swift      # Confirm/discard captured image
├── StickerCollectionView.swift   # Grid view of saved stickers
├── StickerCaptureStore.swift     # Local sticker storage
├── CollectionUpdater.swift       # Collection state management
└── CustomTabBar.swift            # Custom bottom navigation bar
```
