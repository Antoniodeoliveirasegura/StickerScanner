//
//  CollectionUpdater.swift
//  StickerScanner
//
//  Created by Antonio on 6/13/25.
//


import Foundation

class CollectionUpdater {
    static let shared = CollectionUpdater()

    let filename = "collection.csv"

    func updateOwnedStickers(numbers: [String]) {
        guard let fileURL = getDocumentsDirectory()?.appendingPathComponent(filename) else {
            print("❌ Failed to find file path")
            return
        }

        do {
            var lines = try String(contentsOf: fileURL, encoding: .utf8).components(separatedBy: .newlines)
            let headers = lines.first?.components(separatedBy: ",") ?? []
            guard let ownedIndex = headers.firstIndex(of: "owned"),
                  let numberIndex = headers.firstIndex(of: "number") else {
                print("❌ Invalid CSV format")
                return
            }

            for i in 1..<lines.count {
                if lines[i].isEmpty { continue }
                var columns = lines[i].components(separatedBy: ",")
                let num = columns[numberIndex].trimmingCharacters(in: .whitespaces)
                
                if numbers.contains(num) {
                    columns[ownedIndex] = "1"
                    lines[i] = columns.joined(separator: ",")
                }
            }

            try lines.joined(separator: "\n").write(to: fileURL, atomically: true, encoding: .utf8)
            print("✅ Updated collection.csv with new owned stickers")

        } catch {
            print("❌ Error reading or writing CSV: \(error.localizedDescription)")
        }
    }

    private func getDocumentsDirectory() -> URL? {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first
    }
}
