import SwiftUI

/// Moves stock premise sentences (消費税は考慮しない。etc.) out of the question text into badges.
/// Only sentences that can be removed cleanly are stripped; the stored question data is untouched.
struct QuizQuestionPremises {
    static let badgeOrder = ["三分法", "消費税なし", "税効果なし"]

    let text: String
    let badges: [String]

    private struct Rule {
        let regex: NSRegularExpression
        let template: String
        let badges: [String]

        init(_ pattern: String, _ template: String, _ badges: [String]) {
            regex = try! NSRegularExpression(pattern: pattern)
            self.template = template
            self.badges = badges
        }
    }

    private static let sentenceStart = "(^|[。？])"

    private static let rules: [Rule] = [
        // 「〜はなく、消費税は考慮しない。」は前半を「〜はない。」として残す。
        Rule("なく、商品売買[はを]三分法で(?:記帳|処理)し、消費税は考慮しない。", "ない。", ["三分法", "消費税なし"]),
        Rule("なく、消費税は考慮しない。", "ない。", ["消費税なし"]),
        Rule("なく、税効果は(?:考慮|適用)しない。", "ない。", ["税効果なし"]),
        // 以降は文全体が前提条件だけのときに限って取り除く。
        Rule(sentenceStart + "(?:商品売買[はを]三分法(?:で記帳し|とし|で処理し)|三分法を用い)、消費税は考慮しない。", "$1", ["三分法", "消費税なし"]),
        Rule(sentenceStart + "消費税は(?:考慮しない|考えない|無視する)。", "$1", ["消費税なし"]),
        Rule(sentenceStart + "(?:商品売買[はを]三分法で記帳している|三分法を採用している|三分法で商品売買を記帳している|三分法を用いる)。", "$1", ["三分法"]),
        Rule(sentenceStart + "税効果は(?:考慮|適用)しない。", "$1", ["税効果なし"]),
    ]

    init(question: String) {
        var text = question
        var found = Set<String>()
        for rule in Self.rules {
            let range = NSRange(text.startIndex..., in: text)
            let replaced = rule.regex.stringByReplacingMatches(in: text, range: range, withTemplate: rule.template)
            if replaced != text {
                text = replaced
                found.formUnion(rule.badges)
            }
        }
        text = text.trimmingCharacters(in: .whitespacesAndNewlines)
        if text.isEmpty {
            self.text = question
            self.badges = []
        } else {
            self.text = text
            self.badges = Self.badgeOrder.filter(found.contains)
        }
    }
}

/// Badges straddle the top edge of the question card so they cost almost no reading height.
struct QuizPremiseBadgeRow: View {
    let badges: [String]

    static let height: CGFloat = 22

    var body: some View {
        HStack(spacing: 6) {
            ForEach(badges, id: \.self) { badge in
                Text(badge)
                    .font(.system(size: 12, weight: .bold))
                    .foregroundColor(.white)
                    .padding(.horizontal, 10)
                    .frame(height: Self.height)
                    .background(Color(red: 0.2, green: 0.45, blue: 0.85), in: Capsule())
                    .shadow(color: .black.opacity(0.15), radius: 2, x: 0, y: 1)
            }
        }
        .accessibilityElement(children: .combine)
        .accessibilityLabel("前提条件: " + badges.joined(separator: "、"))
    }
}
