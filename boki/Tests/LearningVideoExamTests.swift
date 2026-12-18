import Foundation

/// 3級・2級の一覧は別のmanifestで、ほかの級の動画を混ぜない。
@main
enum LearningVideoExamTests {
    static func main() throws {
        let decoder = JSONDecoder()
        let g3 = try decoder.decode(LearningVideoCatalog.self, from: Data(contentsOf: URL(fileURLWithPath: CommandLine.arguments[1]))).validated()
        let g2 = try decoder.decode(LearningVideoCatalog.self, from: Data(contentsOf: URL(fileURLWithPath: CommandLine.arguments[2]))).validated()
        precondition(g3.exam == LearningVideoExam.grade3.title && g3.topics.count == 51 && g3.shorts.count == 153)
        precondition(g2.exam == LearningVideoExam.grade2.title && g2.topics.count == 43 && g2.shorts.count == 129)
        precondition(g2.categories == ["商業簿記", "工業簿記"] || g2.categories == ["工業簿記", "商業簿記"])
        for catalog in [g3, g2] {
            precondition(catalog.topics.allSatisfy { $0.main.access == "premium" && $0.main.preview != nil
                && $0.shorts.map(\.access) == ["free", "premium", "premium"] })
        }
        precondition((try? LearningVideoCatalog(exam: g3.exam, topics: [g2.topics[0]]).validated()) == nil)
        precondition((try? LearningVideoCatalog(exam: g2.exam, topics: [g3.topics[0]]).validated()) == nil)
        precondition(LearningVideoExam(course: "grade2") == .grade2 && LearningVideoExam(course: "grade1") == .grade3
            && LearningVideoExam(course: "training") == .grade3)
        let url2 = LearningVideoDelivery.manifestURL(for: .grade2)
        precondition(url2.absoluteString.contains("learning-videos%2Faccess-v1%2Fmanifest%2D2kyu.json")
            || url2.absoluteString.contains("learning%2Dvideos%2Faccess%2Dv1%2Fmanifest%2D2kyu%2Ejson"), url2.absoluteString)
        precondition(url2.query == LearningVideoDelivery.manifestURL.query)
        precondition(LearningVideoDelivery.manifestURL(for: .grade3) == LearningVideoDelivery.manifestURL)
        let clip = LearningVideoDelivery.url(for: g2.shorts[0].id)
        precondition(clip.path.hasSuffix("/access-v1/" + g2.shorts[0].id) && clip.query == url2.query)
        print("PASS 94 topics, grade isolation, course mapping and 2級 URLs")
    }
}
