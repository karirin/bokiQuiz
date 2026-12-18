// Run from boki/: swift Scripts/install_bookkeeping_dungeon_environments.swift
// Package generated art into existing asset slots, preserving sprite alpha and
// square canvas dimensions so the map's row heights and hit targets stay stable.
import AppKit

struct Generation: Decodable {
    let key: String
    let alpha: Bool
    let generatedPath: String
}

let root = URL(fileURLWithPath: FileManager.default.currentDirectoryPath)
let output = root.appendingPathComponent("GeneratedAssets/BookkeepingDungeonEnvironments")
let sourceFolder = output.appendingPathComponent("sources")
let fm = FileManager.default
try fm.createDirectory(at: sourceFolder, withIntermediateDirectories: true)
let records = try JSONDecoder().decode([Generation].self, from: Data(contentsOf: output.appendingPathComponent("generation-records.json")))
let catalog = root.appendingPathComponent("Assets.xcassets")
let assets = fm.enumerator(at: catalog, includingPropertiesForKeys: nil)!.allObjects.compactMap { $0 as? URL }.filter { $0.pathExtension == "imageset" }
let names = [
    "ledger-background": ["背景2ダンジョン", "ダンジョン背景2"],
    "vault-background": ["背景3ダンジョン", "ダンジョン背景3"],
    "ledger-platform": ["足場2"], "ledger-boss-platform": ["ボス足場2"],
    "vault-platform": ["足場3"], "vault-boss-platform": ["ボス足場3"],
]
var installed: [[String: Any]] = []
for record in records {
    let localSource = sourceFolder.appendingPathComponent(record.key + ".png")
    // Subsequent installs can use the workspace copy without the imagegen cache.
    if !fm.fileExists(atPath: localSource.path) {
        try fm.copyItem(atPath: record.generatedPath, toPath: localSource.path)
    }
    for name in names[record.key]! {
        let folder = assets.first { $0.deletingPathExtension().lastPathComponent.precomposedStringWithCanonicalMapping == name }!
        let metadata = try JSONSerialization.jsonObject(with: Data(contentsOf: folder.appendingPathComponent("Contents.json"))) as! [String: Any]
        let filename = (metadata["images"] as! [[String: Any]]).compactMap { $0["filename"] as? String }.first!
        let destination = folder.appendingPathComponent(filename)
        if record.alpha {
            let source = NSImage(contentsOf: localSource)!
            let side = record.key.contains("boss") ? 1000 : 500
            let bitmap = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: side, pixelsHigh: side, bitsPerSample: 8, samplesPerPixel: 4, hasAlpha: true, isPlanar: false, colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0)!
            NSGraphicsContext.saveGraphicsState()
            NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: bitmap)
            NSGraphicsContext.current!.imageInterpolation = .high
            let scale = CGFloat(side) * 0.94 / max(source.size.width, source.size.height)
            let size = NSSize(width: source.size.width * scale, height: source.size.height * scale)
            source.draw(in: NSRect(x: (CGFloat(side) - size.width) / 2, y: (CGFloat(side) - size.height) / 2, width: size.width, height: size.height), from: .zero, operation: .copy, fraction: 1)
            NSGraphicsContext.restoreGraphicsState()
            try bitmap.representation(using: .png, properties: [:])!.write(to: destination)
        } else {
            try Data(contentsOf: localSource).write(to: destination)
        }
        installed.append(["key": record.key, "assetName": name, "path": destination.path.replacingOccurrences(of: root.path + "/", with: ""), "source": "sources/" + record.key + ".png"])
    }
}
let manifest: [String: Any] = ["tool": "built-in image_gen", "date": "2026-10-30", "areas": ["53...101": "ledger", "102...150": "vault"], "assets": installed]
try JSONSerialization.data(withJSONObject: manifest, options: [.prettyPrinted, .sortedKeys, .withoutEscapingSlashes]).write(to: output.appendingPathComponent("generation-manifest.json"))
print("Installed \(records.count) generated images into \(installed.count) dungeon asset slots.")
