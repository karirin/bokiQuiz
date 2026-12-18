import Foundation

struct LearningVideoEndSuggestion: Identifiable {
    var id: String { item.id }
    let item: LearningVideoItem
    let heading: String
    let completed: Bool
}

/// Catalog metadata and local viewing records are enough to choose the next
/// lessons. This never fetches videos or changes viewing/access records.
enum LearningVideoEndSuggestions {
    fileprivate static let libraryGroups = [
        ["boki_basics", "boki_groups", "boki_posting", "boki_denpyo", "boki_seisan", "boki_zaimu"],
        ["boki_cash", "boki_current", "boki_petty", "boki_deposit", "boki_ginko"],
        ["boki_merch", "boki_kake", "boki_credit", "boki_tegata", "boki_arinaka", "boki_uriagegenka", "boki_henpin", "boki_tanaoroshi"],
        ["boki_advance", "boki_mishu", "boki_karibarai", "boki_tatekae", "boki_kashitsuke", "boki_keika", "boki_kyuryo"],
        ["boki_kotei", "boki_genka", "boki_lease", "boki_asshuku", "boki_software"],
        ["boki_kashidaore", "boki_hikiate", "boki_keika", "boki_chozo", "boki_kessan"],
        ["boki_shohizei", "boki_hojinzei", "boki_zeikoka"],
        ["boki_kabushiki", "boki_kabunushi", "boki_yuka", "boki_renketsu"],
        ["boki_denpyo", "boki_posting", "boki_arinaka", "boki_seisan", "boki_shimekiri"],
        ["boki_kogyo", "boki_kobetsu", "boki_sogo", "boki_hyojun", "boki_cvp", "boki_bumon"],
        // 簿記2級
        ["boki2_shokyaku", "boki2_hasuu", "boki2_sonota"],
        ["boki2_kappu", "boki2_kenkari", "boki2_jokyaku", "boki2_teiritsu", "boki2_shuzen", "boki2_mikessan", "boki2_noren"],
        ["boki2_denshi", "boki2_waribiki"],
        ["boki2_henpin", "boki2_tairitsu", "boki2_ekimu", "boki2_ninshiki"],
        ["boki2_zoshi", "boki2_haito", "boki2_kazei", "boki2_taishoku"],
        ["boki2_miji", "boki2_sosai", "boki2_kaishi", "boki2_renseisan"],
        ["boki2_kanjo", "boki2_zairyo", "boki2_zairyosa", "boki2_romu", "boki2_kansetsu", "boki2_hokoku"],
        ["boki2_yotei", "boki2_seizosa", "boki2_genkasa", "boki2_kotei", "boki2_shrutter"],
        ["boki2_shikakari", "boki2_shison", "boki2_kumibetsu", "boki2_tokyu", "boki2_koteibetsu"],
        ["boki2_shisonhi", "boki2_sogohaifu", "boki2_honsha"]
    ]

    static func choices(after current: LearningVideoItem, in catalog: LearningVideoCatalog,
                        records: [String: LearningVideoProgress]) -> [LearningVideoEndSuggestion] {
        guard let currentIndex = catalog.topics.firstIndex(where: { $0.id == current.topicID }) else { return [] }
        let ranked = rankedCandidates(after: current, in: catalog, records: records, currentIndex: currentIndex)
        var items = Array(ranked.prefix(2))
        if current.isShort {
            let shorts = catalog.shorts
            guard let index = shorts.firstIndex(where: { $0.id == current.id }) else { return [] }
            let remaining = shorts.filter { $0.id != current.id }
            let next = shorts.dropFirst(index + 1).first ?? ranked.first ?? remaining.first
            items = next.map { [$0] } ?? []
            if let recommendation = ranked.first(where: { $0.id != next?.id })
                ?? remaining.first(where: { $0.id != next?.id }) {
                items.append(recommendation)
            }
        }
        return items.enumerated().map { position, item in
            LearningVideoEndSuggestion(item: item, heading: position == 0 ? "次の動画" : "おすすめ",
                                       completed: records[item.id]?.completed == true)
        }
    }

    private static func rankedCandidates(after current: LearningVideoItem, in catalog: LearningVideoCatalog,
                                         records: [String: LearningVideoProgress], currentIndex: Int) -> [LearningVideoItem] {
        let topic = catalog.topics[currentIndex]
        let candidates = catalog.topics.enumerated().compactMap { index, topic -> (offset: Int, element: LearningVideoItem, category: String)? in
            guard topic.id != current.topicID else { return nil }
            let items = topic.items(shorts: current.isShort)
            guard let item = items.first(where: { records[$0.id]?.completed != true }) ?? items.first else { return nil }
            return (index, item, topic.category)
        }
        let ranked = candidates.sorted { lhs, rhs in
            let left = lhs.element, right = rhs.element
            let leftCompleted = records[left.id]?.completed == true
            let rightCompleted = records[right.id]?.completed == true
            if leftCompleted != rightCompleted { return !leftCompleted }
            if (lhs.category == topic.category) != (rhs.category == topic.category) {
                return lhs.category == topic.category
            }
            // Keep future manifest additions usable without editing this list.
            let leftDistance = (lhs.offset - currentIndex + catalog.topics.count) % catalog.topics.count
            let rightDistance = (rhs.offset - currentIndex + catalog.topics.count) % catalog.topics.count
            return leftDistance < rightDistance
        }
        return ranked.map(\.element)
    }
}

/// Only clips from the active catalog and the current account participate.
/// Collapse shorts and the main lesson into one signal per topic.
struct LearningVideoRecommendations {
    let source: LearningVideoTopic?
    let topics: [LearningVideoTopic]

    static func make(in catalog: LearningVideoCatalog,
                     records: [String: LearningVideoProgress]) -> Self? {
        var recent: [(index: Int, date: Date)] = []
        var unseen = Set<Int>()
        for (index, topic) in catalog.topics.enumerated() {
            let dates = ([topic.main] + topic.shorts).compactMap { clip -> Date? in
                guard let record = records[clip.file],
                      record.watchedFraction(duration: clip.seconds) > 0 else { return nil }
                return record.updatedAt ?? .distantPast
            }
            if let date = dates.max() {
                recent.append((index, date))
            } else {
                unseen.insert(index)
            }
        }
        guard !unseen.isEmpty else { return nil }
        recent.sort { $0.date == $1.date ? $0.index < $1.index : $0.date > $1.date }

        // Keep the explanation accurate. The most recent topic that still has
        // unseen matches sets the pool. Other recent topics refine its order.
        let groups = LearningVideoEndSuggestions.libraryGroups
        func neighbors(_ index: Int) -> [String] {
            let id = catalog.topics[index].id
            return groups.flatMap { group -> [String] in
                guard let i = group.firstIndex(of: id) else { return [] }
                return Array(group.dropFirst(i + 1)) + group.prefix(i)
            }
        }
        let interests = recent.prefix(6).map { Set(neighbors($0.index)) }
        for seed in recent {
            let source = catalog.topics[seed.index]
            let related = neighbors(seed.index)
            var pool = unseen.filter { related.contains(catalog.topics[$0].id) }
            if pool.isEmpty {
                pool = unseen.filter { catalog.topics[$0].category == source.category }
            }
            guard !pool.isEmpty else { continue }
            let count = catalog.topics.count
            var ranked: [(topic: LearningVideoTopic, score: Int, order: Int)] = []
            for index in pool {
                let topic = catalog.topics[index]
                let score = interests.filter { $0.contains(topic.id) }.count
                let distance = (index - seed.index + count) % count
                let order = related.firstIndex(of: topic.id) ?? distance
                ranked.append((topic, score, order))
            }
            ranked.sort { lhs, rhs in
                if lhs.score != rhs.score { return lhs.score > rhs.score }
                return lhs.order < rhs.order
            }
            return Self(source: source, topics: ranked.prefix(6).map(\.topic))
        }
        // Start with the introductory lessons in catalog order. If the viewer
        // exhausts related topics, suggest other unseen lessons in the same order.
        let suggestions = unseen.sorted().prefix(6).map { catalog.topics[$0] }
        return Self(source: nil, topics: suggestions)
    }
}
