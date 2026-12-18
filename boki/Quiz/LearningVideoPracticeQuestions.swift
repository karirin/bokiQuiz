import Foundation

/// Stable question IDs let the topic and the player share the same five exercises.
@MainActor
enum LearningVideoPracticeQuestions {
    static let roundSize = 5
    private static let questionIDs: [String: [String]] = [
        "boki_basics": [
            "journal.p1",
            "journal.p2",
            "journal.p3",
            "journal.c1",
            "journal.c2"
        ],
        "boki_groups": [
            "boki-chatgpt-20261007-g3-foundation-012",
            "boki-chatgpt-20261007-g3-foundation-001",
            "boki-chatgpt-20261007-g3-foundation-003",
            "boki-chatgpt-20261007-g3-foundation-013",
            "boki-chatgpt-20261007-g3-foundation-045"
        ],
        "boki_posting": [
            "boki-2026-g3-books-007",
            "boki-chatgpt-20261007-g3-books-practice-064",
            "n3-closing-comprehensive-108",
            "boki-chatgpt-20261007-g3-books-091",
            "boki-chatgpt-20261007-g3-books-090"
        ],
        "boki_cash": [
            "cashShortage.p1",
            "cashShortage.p2",
            "cashShortage.p3",
            "cashShortage.c1",
            "cashShortage.c2"
        ],
        "boki_current": [
            "n3-closing-comprehensive-126",
            "boki-chatgpt-20261007-g3-journal-004",
            "boki-chatgpt-20261007-g3-books-015",
            "boki-chatgpt-20261007-g3-closing-practice-053",
            "n3-closing-comprehensive-115"
        ],
        "boki_petty": [
            "boki-chatgpt-20261007-g3-journal-013",
            "boki-chatgpt-20261007-g3-books-practice-007",
            "boki-chatgpt-20261007-g3-books-practice-094",
            "boki-chatgpt-20261007-g3-books-practice-072",
            "boki-chatgpt-20261007-g3-books-practice-038"
        ],
        "boki_deposit": [
            "boki-chatgpt-20261007-g3-journal-005",
            "boki-chatgpt-20261007-g3-foundation-028",
            "boki-chatgpt-20261007-g3-journal-006",
            "boki-chatgpt-20261007-g3-foundation-037",
            "boki-chatgpt-20261007-g3-journal-007"
        ],
        "boki_merch": [
            "merchandise.p1",
            "merchandise.p2",
            "merchandise.p3",
            "merchandise.c2",
            "boki-chatgpt-20261007-g3-journal-019"
        ],
        "boki_kake": [
            "merchandise.c1",
            "boki-chatgpt-20261007-g3-books-037",
            "boki-chatgpt-20261007-g3-journal-002",
            "boki-chatgpt-20261007-g3-books-042",
            "boki-chatgpt-20261007-g3-books-019"
        ],
        "boki_credit": [
            "boki-chatgpt-20261007-g3-journal-032",
            "boki-chatgpt-20261007-g3-journal-031",
            "boki-chatgpt-20261007-g3-journal-033",
            "boki-chatgpt-20261007-g3-journal-034",
            "boki-2026-g2-journal-001"
        ],
        "boki_advance": [
            "advances.p1",
            "advances.p2",
            "advances.p3",
            "advances.c1",
            "advances.c2"
        ],
        "boki_mishu": [
            "boki-chatgpt-20261007-g3-foundation-038",
            "boki-chatgpt-20261007-g3-books-075",
            "boki-chatgpt-20261007-g3-foundation-024",
            "boki-chatgpt-20261007-g3-foundation-039",
            "boki-chatgpt-20261007-g3-foundation-043"
        ],
        "boki_karibarai": [
            "boki-chatgpt-20261007-g3-journal-062",
            "boki-chatgpt-20261007-g3-journal-065",
            "boki-chatgpt-20261007-g3-journal-068",
            "boki-chatgpt-20261007-g3-books-082",
            "boki-chatgpt-20261007-g3-books-practice-002"
        ],
        "boki_tatekae": [
            "boki-chatgpt-20261007-g3-journal-086",
            "boki-chatgpt-20261007-g3-books-073",
            "boki-chatgpt-20261007-g3-journal-084",
            "boki-chatgpt-20261007-g3-journal-087",
            "boki-chatgpt-20261007-g3-journal-088"
        ],
        "boki_tegata": [
            "notes.c1",
            "notes.p1",
            "notes.p2",
            "boki-chatgpt-20261007-g3-journal-073",
            "boki-chatgpt-20261007-g3-journal-080"
        ],
        "boki_kashitsuke": [
            "boki-chatgpt-20261007-g3-foundation-040",
            "boki-chatgpt-20261007-g3-foundation-002",
            "boki-chatgpt-20261007-g3-closing-practice-077",
            "boki-chatgpt-20261007-g3-books-018",
            "boki-chatgpt-20261007-g3-foundation-047"
        ],
        "boki_kotei": [
            "boki-chatgpt-20261007-g3-closing-024",
            "boki-chatgpt-20261007-g3-closing-054",
            "boki-chatgpt-20261007-g3-closing-practice-036",
            "boki-chatgpt-20261007-g3-closing-practice-066",
            "boki-chatgpt-20261007-g3-closing-044"
        ],
        "boki_genka": [
            "depreciation.p1",
            "depreciation.p2",
            "depreciation.p3",
            "depreciation.c1",
            "depreciation.c2"
        ],
        "boki_kashidaore": [
            "allowance.p1",
            "allowance.p2",
            "allowance.p3",
            "allowance.c1",
            "allowance.c2"
        ],
        "boki_shohizei": [
            "boki-chatgpt-20261007-g3-closing-practice-072",
            "boki-chatgpt-20261007-g3-closing-practice-055",
            "boki-chatgpt-20261007-g3-books-practice-068",
            "n3-closing-comprehensive-085",
            "n3-closing-comprehensive-075"
        ],
        "boki_hojinzei": [
            "boki-chatgpt-20261007-g3-closing-practice-028",
            "boki-chatgpt-20261007-g3-closing-practice-033",
            "n3-closing-comprehensive-086",
            "n3-closing-comprehensive-059",
            "n3-closing-comprehensive-079"
        ],
        "boki_kabushiki": [
            "boki-chatgpt-20261007-g3-foundation-035",
            "boki-chatgpt-20261007-g3-closing-practice-086",
            "boki-chatgpt-20261007-g3-foundation-077",
            "boki-chatgpt-20261007-g3-closing-049",
            "boki-chatgpt-20261007-g3-foundation-011"
        ],
        "boki_denpyo": [
            "boki-chatgpt-20261007-g3-books-071",
            "boki-chatgpt-20261007-g3-books-practice-048",
            "boki-chatgpt-20261007-g3-books-072",
            "boki-chatgpt-20261007-g3-books-practice-022",
            "boki-chatgpt-20261007-g3-books-006"
        ],
        "boki_uriagegenka": [
            "costOfSales.p1",
            "costOfSales.p2",
            "costOfSales.p3",
            "costOfSales.c1",
            "costOfSales.c2"
        ],
        "boki_keika": [
            "accruals.p1",
            "accruals.p2",
            "accruals.p3",
            "accruals.c1",
            "accruals.c2"
        ],
        "boki_chozo": [
            "boki-chatgpt-20261007-g3-closing-097",
            "boki-chatgpt-20261007-g3-closing-practice-082",
            "boki-chatgpt-20261007-g3-closing-practice-037",
            "boki-chatgpt-20261007-g3-closing-052",
            "boki-chatgpt-20261007-g3-books-practice-085"
        ],
        "boki_arinaka": [
            "boki-chatgpt-20261007-g3-books-practice-026",
            "boki-chatgpt-20261007-g3-books-053",
            "boki-chatgpt-20261007-g3-books-practice-098",
            "boki-chatgpt-20261007-g3-books-practice-055",
            "boki-chatgpt-20261007-g3-books-practice-020"
        ],
        "boki_seisan": [
            "n3-closing-comprehensive-111",
            "boki-chatgpt-20261007-g3-closing-practice-067",
            "boki-chatgpt-20261007-g3-closing-050",
            "boki-chatgpt-20261007-g3-closing-practice-004",
            "boki-chatgpt-20261007-g3-closing-practice-043"
        ],
        "boki_zaimu": [
            "boki-chatgpt-20261007-g3-closing-086",
            "boki-chatgpt-20261007-g3-closing-practice-064",
            "n3-closing-comprehensive-116",
            "boki-chatgpt-20261007-g3-closing-070",
            "boki-chatgpt-20261007-g3-foundation-006"
        ],
        "boki_shimekiri": [
            "boki-chatgpt-20261007-g3-closing-practice-059",
            "boki-chatgpt-20261007-g3-foundation-051",
            "boki-chatgpt-20261007-g3-closing-039",
            "boki-chatgpt-20261007-g3-closing-009",
            "boki-chatgpt-20261007-g3-closing-practice-005"
        ],
        "boki_ginko": [
            "boki-chatgpt-20261007-g2-books-practice-032",
            "boki-chatgpt-20261007-g2-books-060",
            "boki-chatgpt-20261007-g2-books-072",
            "boki-chatgpt-20261007-g2-books-practice-088",
            "boki-chatgpt-20261007-g2-books-032"
        ],
        "boki_yuka": [
            "n2-commercial-assets-083",
            "n2-commercial-assets-081",
            "n2-commercial-assets-021",
            "n2-commercial-assets-082",
            "boki-chatgpt-20261007-g2-comprehensive-084"
        ],
        "boki_lease": [
            "boki-chatgpt-20261007-g2-assets-043",
            "n2-commercial-assets-010",
            "n2-commercial-assets-030",
            "n2-commercial-assets-070",
            "boki-chatgpt-20261007-g2-assets-049"
        ],
        "boki_gaika": [
            "n2-commercial-assets-097",
            "boki-chatgpt-20261007-g2-assets-081",
            "boki-chatgpt-20261007-g2-journal-practice-047",
            "boki-chatgpt-20261007-g2-journal-practice-032",
            "boki-chatgpt-20261007-g2-journal-practice-012"
        ],
        "boki_asshuku": [
            "n2-commercial-assets-088",
            "boki-chatgpt-20261007-g2-journal-087",
            "boki-chatgpt-20261007-g2-assets-029",
            "boki-chatgpt-20261007-g2-comprehensive-073",
            "n2-commercial-assets-029"
        ],
        "boki_zeikoka": [
            "n2-commercial-assets-007",
            "boki-chatgpt-20261007-g2-comprehensive-045",
            "boki-chatgpt-20261007-g2-assets-004",
            "boki-chatgpt-20261007-g2-closing-001",
            "boki-chatgpt-20261007-g2-closing-009"
        ],
        "boki_hikiate": [
            "boki-chatgpt-20261007-g2-journal-028",
            "n2-commercial-assets-074",
            "n2-commercial-assets-094",
            "boki-chatgpt-20261007-g2-assets-061",
            "boki-chatgpt-20261007-g2-comprehensive-086"
        ],
        "boki_kabunushi": [
            "boki-chatgpt-20261007-g2-comprehensive-039",
            "boki-chatgpt-20261007-g2-comprehensive-026",
            "boki-chatgpt-20261007-g2-comprehensive-032",
            "boki-chatgpt-20261007-g2-comprehensive-031",
            "boki-chatgpt-20261007-g2-journal-037"
        ],
        "boki_honshiten": [
            "n2-commercial-consolidation-126",
            "boki-chatgpt-20261007-g2-consolidation-013",
            "n2-commercial-consolidation-061",
            "boki-chatgpt-20261007-g2-consolidation-001",
            "n2-commercial-consolidation-001"
        ],
        "boki_renketsu": [
            "n2-commercial-consolidation-110",
            "n2-commercial-consolidation-027",
            "n2-commercial-consolidation-127",
            "n2-commercial-consolidation-090",
            "n2-commercial-consolidation-051"
        ],
        "boki_kogyo": [
            "n2-cost-elements-overhead-241",
            "n2-cost-elements-overhead-009",
            "n2-cost-elements-overhead-125",
            "n2-cost-elements-overhead-101",
            "boki-chatgpt-20261007-g2-cost-management-089"
        ],
        "boki_kobetsu": [
            "n2-cost-elements-overhead-072",
            "n2-cost-elements-overhead-109",
            "n2-cost-elements-overhead-065",
            "n2-cost-elements-overhead-061",
            "n2-cost-elements-overhead-012"
        ],
        "boki_sogo": [
            "boki-chatgpt-20261007-g2-cost-overhead-002",
            "boki-chatgpt-20261007-g2-cost-overhead-078",
            "boki-chatgpt-20261007-g2-cost-overhead-064",
            "boki-chatgpt-20261007-g2-cost-overhead-037",
            "boki-chatgpt-20261007-g2-cost-overhead-060"
        ],
        "boki_hyojun": [
            "boki-chatgpt-20261007-g2-cost-foundation-081",
            "n2-cost-standard-cvp-065",
            "n2-cost-standard-cvp-061",
            "n2-cost-standard-cvp-001",
            "n2-cost-standard-cvp-045"
        ],
        "boki_cvp": [
            "n2-cost-standard-cvp-073",
            "boki-chatgpt-20261007-g2-cost-direct-001",
            "n2-cost-standard-cvp-052",
            "n2-cost-standard-cvp-017",
            "n2-cost-standard-cvp-037"
        ],
        // Lessons added later use the confirmation question shown in their video.
        "boki2_shokyaku": ["n2-commercial-assets-064"],
        "boki2_hasuu": ["n2-commercial-assets-044"],
        "boki2_kappu": ["n2-commercial-assets-089"],
        "boki2_kenkari": ["n2-commercial-assets-068"],
        "boki2_jokyaku": ["n2-commercial-assets-069"],
        "boki2_teiritsu": ["n2-commercial-assets-066"],
        "boki2_noren": ["n2-commercial-consolidation-008"],
        "boki2_denshi": ["boki-chatgpt-20261007-g2-books-practice-003"],
        "boki2_waribiki": ["boki-chatgpt-20261007-g2-books-practice-051"],
        "boki2_henpin": ["boki-chatgpt-20261007-g2-comprehensive-053"],
        "boki2_tairitsu": ["boki-chatgpt-20261007-g2-comprehensive-051"],
        "boki2_ekimu": ["boki-chatgpt-20261007-g2-books-practice-021"],
        "boki2_ninshiki": ["boki-chatgpt-20261007-g2-journal-078"],
        "boki2_zoshi": ["boki-chatgpt-20261007-g2-comprehensive-027"],
        "boki2_haito": ["boki-chatgpt-20261007-g2-comprehensive-029"],
        "boki2_kazei": ["boki-chatgpt-20261007-g2-closing-020"],
        "boki2_mikessan": ["n2-commercial-assets-047"],
        "boki2_shuzen": ["n2-commercial-assets-027"],
        "boki2_miji": ["n2-commercial-consolidation-017"],
        "boki2_sosai": ["boki-chatgpt-20261007-g2-consolidation-053"],
        "boki2_kanjo": ["boki-chatgpt-20261007-g2-cost-overhead-039"],
        "boki2_zairyo": ["n2-cost-elements-overhead-043"],
        "boki2_zairyosa": ["n2-cost-elements-overhead-023"],
        "boki2_romu": ["n2-cost-elements-overhead-006"],
        "boki2_yotei": ["n2-cost-elements-overhead-017"],
        "boki2_kansetsu": ["n2-cost-elements-overhead-237"],
        "boki2_shikakari": ["boki-chatgpt-20261007-g2-cost-overhead-007"],
        "boki2_shison": ["boki-chatgpt-20261007-g2-cost-overhead-071"],
        "boki2_kumibetsu": ["boki-chatgpt-20261007-g2-cost-overhead-044"],
        "boki2_tokyu": ["boki-chatgpt-20261007-g2-cost-overhead-060"],
        "boki2_kotei": ["boki-chatgpt-20261007-g2-cost-management-060"],
        "boki2_genkasa": ["boki-chatgpt-20261007-g2-cost-management-010"],
        "boki2_seizosa": ["n2-cost-elements-overhead-019"],
        "boki2_shrutter": ["n2-cost-standard-cvp-010"],
        "boki2_koteibetsu": ["boki-chatgpt-20261007-g2-cost-overhead-087"],
        "boki2_sogohaifu": ["boki-chatgpt-20261007-g2-cost-direct-012"],
        "boki2_kaishi": ["boki-chatgpt-20261007-g2-consolidation-082"],
        "boki2_renseisan": ["boki-chatgpt-20261007-g2-consolidation-024"],
        "boki2_sonota": ["boki-chatgpt-20261007-g2-closing-013"],
        "boki2_taishoku": ["n2-commercial-assets-075"],
        "boki_kessan": ["boki-chatgpt-20261007-g3-closing-practice-035"],
        "boki_kyuryo": ["boki-chatgpt-20261007-g3-journal-087"],
    ]

    private static let byID: [String: QuizQuestion] = {
        let banks: [[QuizQuestion]] = [
            ChatGPTBookkeeping2026Questions.grade2CommercialAssets,
            ChatGPTBookkeeping2026Questions.grade2CommercialBooks,
            ChatGPTBookkeeping2026Questions.grade2CommercialBooksPractice,
            ChatGPTBookkeeping2026Questions.grade2CommercialClosing,
            ChatGPTBookkeeping2026Questions.grade2CommercialComprehensive,
            ChatGPTBookkeeping2026Questions.grade2CommercialConsolidation,
            ChatGPTBookkeeping2026Questions.grade2CommercialJournal,
            ChatGPTBookkeeping2026Questions.grade2CommercialJournalPractice,
            ChatGPTBookkeeping2026Questions.grade2CostDirect,
            ChatGPTBookkeeping2026Questions.grade2CostFoundation,
            ChatGPTBookkeeping2026Questions.grade2CostManagement,
            ChatGPTBookkeeping2026Questions.grade2CostOverhead,
            ChatGPTBookkeeping2026Questions.grade3Books,
            ChatGPTBookkeeping2026Questions.grade3BooksPractice,
            ChatGPTBookkeeping2026Questions.grade3Closing,
            ChatGPTBookkeeping2026Questions.grade3ClosingPractice,
            ChatGPTBookkeeping2026Questions.grade3Foundation,
            ChatGPTBookkeeping2026Questions.grade3Journal,
            ReviewedBookkeeping2026Questions.grade2CommercialJournal,
            ReviewedBookkeeping2026Questions.grade3Books,
            grade2CommercialAssetsQuestions,
            grade2CommercialConsolidationQuestions,
            grade2CostElementsOverheadQuestions,
            grade2CostStandardCVPQuestions,
            grade3ClosingComprehensiveQuestions,
        ]
        let courseQuestions = WeaknessCourseCatalog.topics.flatMap { $0.practice + $0.checks }.map {
            QuizQuestion(id: $0.id, question: $0.prompt, choices: $0.choices,
                         correctAnswerIndex: $0.correctIndex, explanation: $0.explanation)
        }
        let selected = Set(questionIDs.values.joined())
        return Dictionary((banks.flatMap { $0 } + courseQuestions).compactMap { question in
            guard let id = question.id, selected.contains(id), question.hasValidAnswer else { return nil }
            return (id, question)
        }, uniquingKeysWith: { first, _ in first })
    }()

    static func hasPractice(for topicID: String) -> Bool {
        !questions(for: topicID).isEmpty
    }

    static func questionCount(for topicID: String) -> Int {
        questions(for: topicID).count
    }

    /// A full round of five, or the single question shown in an added lesson.
    static func questions(for topicID: String) -> [QuizQuestion] {
        guard let ids = questionIDs[topicID], ids.count == roundSize || ids.count == 1 else { return [] }
        let questions = ids.compactMap { byID[$0] }
        return questions.count == ids.count ? questions : []
    }

    /// A full five-question round keeps its question even when an added lesson reuses it.
    static func topic(for questionID: String) -> String? {
        questionIDs.first { $0.value.count == roundSize && $0.value.contains(questionID) }?.key
            ?? questionIDs.first { $0.value.contains(questionID) }?.key
    }
}
