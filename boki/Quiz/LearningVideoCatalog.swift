import Foundation

/// Video grades follow the bookkeeping course chosen in the learning mode.
enum LearningVideoExam: String, CaseIterable {
    case grade3, grade2
    // Shared with BookkeepingLearningCourse so the library opens the chosen grade.
    static let selectionKey = "learning.bookkeeping.course"

    init(identifier: String) {
        self = identifier.hasPrefix("boki2_") ? .grade2 : .grade3
    }

    /// Other courses (1級・トレーニングなど) show 3級 without changing the learning mode.
    init(course: String) {
        self = LearningVideoExam(rawValue: course) ?? .grade3
    }

    var title: String {
        switch self {
        case .grade3: return "日商簿記"
        case .grade2: return "日商簿記2級"
        }
    }

    var tabTitle: String {
        switch self {
        case .grade3: return "簿記3級"
        case .grade2: return "簿記2級"
        }
    }

    var accessibilityTitle: String {
        switch self {
        case .grade3: return "日商簿記3級"
        case .grade2: return "日商簿記2級"
        }
    }

    var manifestFilename: String {
        switch self {
        case .grade3: return "manifest.json"
        case .grade2: return "manifest-2kyu.json"
        }
    }

    var bundledManifestName: String {
        switch self {
        case .grade3: return "learning-videos-manifest"
        case .grade2: return "learning-videos-2kyu-manifest"
        }
    }
}

/// Decode the source manifest without rewriting its topics or video metadata.
struct LearningVideoCatalog: Codable {
    let exam: String
    let topics: [LearningVideoTopic]

    func validated() throws -> Self {
        guard let selected = LearningVideoExam.allCases.first(where: { $0.title == exam }), !topics.isEmpty,
              Set(topics.map(\.id)).count == topics.count,
              topics.allSatisfy({ LearningVideoExam(identifier: $0.id) == selected }) else { throw LearningVideoError.invalidCatalog }
        let clips = topics.flatMap { [$0.main] + $0.shorts }
        guard Set(clips.map(\.file)).count == clips.count,
              topics.allSatisfy({ !$0.id.isEmpty && !$0.title.isEmpty && !$0.category.isEmpty }),
              clips.allSatisfy({ Self.validFilename($0.file) && LearningVideoExam(identifier: $0.file) == selected
                  && $0.seconds.isFinite && $0.seconds > 0 })
        else { throw LearningVideoError.invalidCatalog }
        for topic in topics {
            if let preview = topic.main.preview {
                guard Self.validFilename(preview.file), preview.file != topic.main.file,
                      preview.seconds.isFinite, preview.seconds > 0, preview.seconds < topic.main.seconds,
                      topic.main.access == "premium" else { throw LearningVideoError.invalidCatalog }
            }
            guard ([topic.main] + topic.shorts).allSatisfy({
                $0.access == nil || $0.access == "free" || $0.access == "premium"
            }) else { throw LearningVideoError.invalidCatalog }
        }
        return self
    }

    static func validFilename(_ file: String) -> Bool {
        file.hasSuffix(".mp4") && !file.hasPrefix(".") && !file.contains("/")
            && !file.contains("\\") && !file.contains("..")
            && file.unicodeScalars.allSatisfy { !CharacterSet.controlCharacters.contains($0) }
    }

    /// Known exam fields have a stable order. Future fields remain discoverable.
    var categories: [String] {
        var seen = Set<String>()
        return topics.map(\.category).filter { seen.insert($0).inserted }
    }

    var shorts: [LearningVideoItem] { topics.flatMap { $0.items(shorts: true) } }
}

struct LearningVideoTopic: Codable, Identifiable {
    let id: String
    let title: String
    let category: String
    let main: LearningVideoClip
    let shorts: [LearningVideoClip]

    func items(shorts: Bool) -> [LearningVideoItem] {
        (shorts ? self.shorts : [main]).map {
            LearningVideoItem(topicID: id, topicTitle: title, clip: $0, isShort: shorts)
        }
    }
}

struct LearningVideoClip: Codable {
    let file: String
    let title: String?
    let seconds: Double
    var access: String? = nil
    var preview: LearningVideoPreview? = nil

    var durationLabel: String {
        let seconds = Int(self.seconds.rounded())
        return String(format: "%d:%02d", seconds / 60, seconds % 60)
    }
}

struct LearningVideoPreview: Codable, Equatable {
    let file: String
    let seconds: Double
}

struct LearningVideoItem: Identifiable {
    var id: String { clip.file }
    let topicID: String
    let topicTitle: String
    let clip: LearningVideoClip
    let isShort: Bool
    var title: String { clip.title ?? topicTitle }
    var isFree: Bool { clip.access == "free" }
    var freePreview: LearningVideoPreview? { isShort ? nil : clip.preview }

    var premiumContinuation: String {
        "この先では、\(topicTitle)を詳しく解説します。"
    }

    var thumbnailName: String { "LearningVideoThumbnail_" + String(id.dropLast(4)) }
}

enum LearningVideoPreviewTransition {
    static func progress(position: Double, duration: Double, fadeDuration: Double = 2) -> Double {
        guard position.isFinite, duration.isFinite, duration > 0,
              fadeDuration.isFinite, fadeDuration > 0 else { return 0 }
        let window = min(fadeDuration, duration)
        let fraction = min(max((position - (duration - window)) / window, 0), 1)
        return fraction * fraction * (3 - 2 * fraction)
    }
}

enum LearningVideoError: LocalizedError {
    case invalidCatalog, unavailable, membershipUnconfirmed
    var errorDescription: String? {
        switch self {
        case .invalidCatalog: return "動画の一覧を読み込めませんでした。しばらくしてから再試行してください。"
        case .unavailable: return "動画に接続できませんでした。通信状況を確認して再試行してください。"
        case .membershipUnconfirmed: return "会員情報を確認できませんでした。通信状況を確認して再試行してください。"
        }
    }
}

enum LearningVideoDelivery {
    // Public download tokens are scoped to the catalog, excerpts and short 1.
    static let manifestURL = URL(string:
        "https://firebasestorage.googleapis.com/v0/b/bokiquiz.firebasestorage.app/o/learning-videos%2Faccess-v1%2Fmanifest.json?alt=media&token=ba14af01-5975-4974-9f98-9b672239477f")!

    static func manifestURL(for exam: LearningVideoExam) -> URL {
        guard exam != .grade3 else { return manifestURL }
        var components = URLComponents(url: manifestURL, resolvingAgainstBaseURL: false)!
        let path = components.path
        let marker = path.range(of: "/o/")!.upperBound
        let directory = String(path[marker...].prefix(through: path[marker...].lastIndex(of: "/")!))
        // Preserve Firebase's encoded object key beside the 3級 catalog.
        components.percentEncodedPath = String(path[..<marker])
            + (directory + exam.manifestFilename).addingPercentEncoding(withAllowedCharacters: .alphanumerics)!
        return components.url!
    }

    static func url(for file: String) -> URL {
        url(for: file, relativeTo: manifestURL(for: LearningVideoExam(identifier: file)))
    }

    static func url(for file: String, relativeTo manifest: URL) -> URL {
        precondition(LearningVideoCatalog.validFilename(file))
        var components = URLComponents(url: manifest, resolvingAgainstBaseURL: false)!
        // Firebase encodes the complete object key after /o/. Resolve media beside
        // the selected manifest so frozen editions never overwrite older videos.
        let path = components.path
        let directory = String(path.prefix(through: path.lastIndex(of: "/")!))
        let allowed = CharacterSet.alphanumerics.union(CharacterSet(charactersIn: "/"))
        let objectMarker = "/o/"
        let markerEnd = directory.range(of: objectMarker)!.upperBound
        let apiPath = String(directory[..<markerEnd])
        let objectPath = String(directory[markerEnd...]) + file
        components.percentEncodedPath = apiPath.addingPercentEncoding(withAllowedCharacters: allowed)!
            + objectPath.addingPercentEncoding(withAllowedCharacters: .alphanumerics)!
        return components.url!
    }
}

struct LearningVideoProgress: Codable, Equatable {
    var seconds: Double = 0
    var completed = false
    // Optional so records saved before the library redesign remain readable.
    var updatedAt: Date?

    /// Completion resets the resume position, but its viewing progress stays full.
    func watchedFraction(duration: Double) -> Double {
        guard duration.isFinite, duration > 0 else { return 0 }
        if completed { return 1 }
        guard seconds.isFinite else { return 0 }
        return min(max(seconds / duration, 0), 1)
    }

    mutating func record(seconds: Double, duration: Double, ended: Bool = false) {
        guard seconds.isFinite, duration.isFinite, duration > 0 else { return }
        self.seconds = min(max(0, seconds), duration)
        updatedAt = Date()
        // Seeking near the end alone does not mark a clip as watched.
        completed = completed || ended
        if ended { self.seconds = 0 }
    }

    func resumePosition(duration: Double) -> Double {
        guard !completed, seconds.isFinite, duration.isFinite, duration > 0,
              seconds < duration - 1 else { return 0 }
        return max(0, seconds)
    }
}
