import SwiftUI

/// Each scene demonstrates the accounting relationship; debit and credit are never shown as a transfer.
struct BookkeepingLessonSceneView: View {
    let topicID: String
    let index: Int
    let step: BookkeepingLessonStep
    let cue: String
    let progress: Double
    let date: Date
    let animated: Bool

    private var breath: Double { animated ? sin(date.timeIntervalSinceReferenceDate * 2 * .pi / 2.8) : 0 }
    private var sway: Double { animated ? sin(date.timeIntervalSinceReferenceDate * 2 * .pi / 4.8) : 0 }
    private var lift: Double { animated ? (1 + sin(date.timeIntervalSinceReferenceDate * 2 * .pi / 3.2)) * 2 : 0 }

    var body: some View {
        VStack(spacing: 8) {
            diagram.frame(minHeight: 142)
            HStack(spacing: 10) {
                ZStack(alignment: .bottom) {
                    Ellipse().fill(BookkeepingLessonPalette.teal.opacity(0.15)).frame(width: 52, height: 8)
                        .scaleEffect(x: 1 - lift * 0.025, y: 1)
                    Image("ReviewSageDentakun").resizable().interpolation(.high).scaledToFit()
                        .frame(width: 78, height: 78)
                        .shadow(color: BookkeepingLessonPalette.teal.opacity(0.18), radius: 2, y: 2)
                        .scaleEffect(x: 1 - breath * 0.012, y: 1 + breath * 0.02, anchor: .bottom)
                        .rotationEffect(.degrees(sway * 2), anchor: .bottom)
                        .offset(x: sway * 1.5, y: -lift)
                }
                BookkeepingLessonTypingText(line: cue, animated: animated)
                    .id("\(topicID).\(index)")
                    .font(.caption.bold()).foregroundStyle(BookkeepingLessonPalette.teal)
                    .fixedSize(horizontal: false, vertical: true)
                    .padding(12).frame(maxWidth: .infinity, alignment: .leading)
                    .background(.white.opacity(0.9), in: RoundedRectangle(cornerRadius: 14))
            }
        }
        .padding(12)
        .background(LinearGradient(colors: [BookkeepingLessonPalette.mint, BookkeepingLessonPalette.cream],
                                   startPoint: .topLeading, endPoint: .bottomTrailing),
                    in: RoundedRectangle(cornerRadius: 20))
    }

    @ViewBuilder private var diagram: some View {
        switch topicID {
        case "journal": journal
        case "merchandise": merchandise
        case "notes": notes
        case "cashShortage": cashShortage
        case "allowance": allowance
        case "depreciation": depreciation
        case "costOfSales": costOfSales
        case "accruals": accruals
        case "advances": advances
        case "breakeven": breakeven
        default: EmptyView()
        }
    }

    private var journal: some View {
        VStack(spacing: 10) {
            if index < 2 {
                HStack(spacing: 8) {
                    tile("archivebox.fill", "備品", index == 0 ? "10,000円分を購入" : "資産が増える ↑", active: true)
                    tile("banknote.fill", "現金", index == 0 ? "10,000円を支払う" : "資産が減る ↓", active: false)
                }
                caption(index == 0 ? "ひとつの取引に、2つの面" : "増加は借方（左）／減少は貸方（右）")
            } else {
                ledger
                caption("借方合計 ＝ 貸方合計")
            }
        }
    }

    private var merchandise: some View {
        VStack(spacing: 10) {
            HStack(spacing: 6) {
                Image(systemName: ["shippingbox.fill", "cart.fill", "arrow.uturn.backward"][index])
                Text(["掛仕入 30,000円", "掛売上 50,000円", "売上返品 5,000円"][index])
            }
            .font(.caption.bold()).foregroundStyle(BookkeepingLessonPalette.teal)
            ledger
            caption(index == 2 ? "売上と売掛金を、返品分だけ減らす" : "三分法・消費税なしの例")
        }
    }

    private var notes: some View {
        VStack(spacing: 10) {
            if index < 2 {
                HStack(spacing: 8) {
                    tile("doc.text.fill", index == 0 ? "受取手形" : "支払手形", index == 0 ? "代金を受け取る権利" : "代金を支払う義務", active: true)
                    tile(index == 0 ? "plus.circle.fill" : "calendar", index == 0 ? "資産" : "負債", index == 0 ? "増加は借方" : "増加は貸方", active: false)
                }
                caption(index == 0 ? "手形を受け取った側" : "手形を振り出した側")
            } else {
                ledger
                caption("受取手形の決済：当座預金に入金")
            }
        }
    }

    private var cashShortage: some View {
        VStack(spacing: 10) {
            if index == 0 {
                moneyBar("帳簿", amount: "10,000円", fraction: 1, color: BookkeepingLessonPalette.teal)
                moneyBar("実際", amount: "9,000円", fraction: 0.9, color: BookkeepingLessonPalette.gold)
                result("不足 1,000円", color: BookkeepingLessonPalette.rose)
            } else {
                ledger
                caption(index == 1 ? "現金の帳簿残高を9,000円へ" : "現金過不足を雑損へ振り替える")
            }
        }
    }

    private var allowance: some View {
        VStack(spacing: 10) {
            if index == 0 {
                HStack(spacing: 8) {
                    tile("doc.plaintext", "売掛金", "500,000円", active: false)
                    tile("percent", "見積率", "2％", active: true)
                }
                result("必要額 10,000円")
            } else if index == 1 {
                moneyBar("必要額", amount: "10,000円", fraction: 1, color: BookkeepingLessonPalette.teal)
                moneyBar("残高", amount: "3,000円", fraction: 0.3, color: BookkeepingLessonPalette.gold)
                result("差額 7,000円を追加")
            } else {
                ledger
                caption("10,000円すべてを繰り入れるわけではない")
            }
        }
    }

    private var depreciation: some View {
        VStack(spacing: 10) {
            if index == 0 {
                HStack(spacing: 8) {
                    tile("archivebox.fill", "取得原価", "120,000円", active: true)
                    tile("calendar", "耐用年数", "5年・残存価額0円", active: false)
                }
                caption("期首から1年間使用・定額法")
            } else if index == 1 {
                Text("120,000円 ÷ 5年").font(.subheadline.bold())
                HStack(spacing: 4) {
                    ForEach(0..<5) { year in
                        VStack(spacing: 5) {
                            RoundedRectangle(cornerRadius: 5)
                                .fill(BookkeepingLessonPalette.teal.opacity(year == 0 ? 1 : 0.25))
                                .frame(height: 30 * max(0.15, min(1, progress * 5 - Double(year))))
                                .frame(height: 30, alignment: .bottom)
                            Text("\(year + 1)年").font(.caption2)
                        }.frame(maxWidth: .infinity)
                    }
                }
                result("1年分 24,000円")
            } else {
                ledger
                caption("費用に配分し、減価償却累計額を増やす")
            }
        }
    }

    private var costOfSales: some View {
        VStack(spacing: 10) {
            if index == 0 {
                moneyBar("期首", amount: "20,000円", fraction: 20000.0 / 320000, color: BookkeepingLessonPalette.gold)
                moneyBar("仕入", amount: "300,000円", fraction: 300000.0 / 320000, color: BookkeepingLessonPalette.teal)
                result("販売可能 320,000円")
            } else {
                moneyBar("合計", amount: "320,000円", fraction: 1, color: BookkeepingLessonPalette.teal)
                moneyBar("期末", amount: "30,000円", fraction: 30000.0 / 320000, color: BookkeepingLessonPalette.gold)
                result(index == 1 ? "売れ残り30,000円を除く" : "売上原価 290,000円")
                if index == 2 { caption("20,000 ＋ 300,000 − 30,000") }
            }
        }
    }

    private var accruals: some View {
        VStack(spacing: 10) {
            if index == 0 {
                HStack(spacing: 8) {
                    tile("banknote", "お金の動き", "支払・受取の時期", active: false)
                    tile("calendar", "発生した期間", "当期分を計上", active: true)
                }
                caption("費用・収益は、発生した期間に合わせる")
            } else if index == 1 {
                periodRow("当期の費用", "翌期分 → 前払費用")
                caption("翌期分を当期の費用から除く")
                result("前払費用は資産")
            } else if index == 2 {
                periodRow("当期分 → 費用に追加", "翌期に支払う")
                result("未払費用は負債")
            } else {
                HStack(spacing: 8) {
                    tile("plus.circle", "未収収益", "当期分を追加／資産", active: true)
                    tile("calendar.badge.clock", "前受収益", "翌期分を除く／負債", active: false)
                }
                caption("収益も同じように期間を調整")
            }
        }
    }

    private var advances: some View {
        VStack(spacing: 10) {
            if index < 2 {
                HStack(spacing: 8) {
                    tile(index == 0 ? "person.fill" : "cart.fill", index == 0 ? "購入側" : "販売側", index == 0 ? "先に手付金を支払う" : "先に手付金を受け取る", active: false)
                    tile("banknote.fill", index == 0 ? "前払金" : "前受金", index == 0 ? "資産" : "負債", active: true)
                }
                caption("商品の引渡し前の手付金")
            } else {
                HStack(spacing: 8) {
                    tile("shippingbox.fill", "購入側", "前払金を減らす", active: true)
                    tile("checkmark.seal.fill", "販売側", "前受金を減らす", active: false)
                }
                caption("引渡し時に、商品代金と精算する")
            }
        }
    }

    private var breakeven: some View {
        VStack(spacing: 10) {
            if index == 0 {
                HStack(spacing: 8) {
                    tile("cart.fill", "販売価格", "1,000円／個", active: true)
                    tile("shippingbox.fill", "変動費", "600円／個", active: false)
                }
                result("限界利益 400円／個")
            } else if index == 1 {
                caption("固定費を、1個当たりの限界利益で割る")
                Text("80,000円 ÷ 400円").font(.title3.bold())
                result("200個で固定費を回収")
            } else {
                moneyBar("売上", amount: "200,000円", fraction: 1, color: BookkeepingLessonPalette.teal)
                moneyBar("総費用", amount: "200,000円", fraction: 1, color: BookkeepingLessonPalette.gold)
                result("200個で、利益 0円")
                caption("総費用＝変動費120,000円＋固定費80,000円")
            }
        }
    }

    private var ledger: some View {
        HStack(alignment: .top, spacing: 8) {
            ledgerEntry(step.left, heading: "借方", active: true)
            ledgerEntry(step.right, heading: "貸方", active: false)
        }
        .overlay(alignment: .bottom) {
            Capsule().fill(BookkeepingLessonPalette.teal.opacity(0.5))
                .frame(height: 3).scaleEffect(x: progress, anchor: .leading)
        }
    }

    private func ledgerEntry(_ text: String, heading: String, active: Bool) -> some View {
        VStack(spacing: 8) {
            Text(heading).font(.caption2.bold())
                .padding(.vertical, 4).frame(maxWidth: .infinity)
                .background(active ? BookkeepingLessonPalette.teal.opacity(0.15) : BookkeepingLessonPalette.gold.opacity(0.15))
            Text(text.replacingOccurrences(of: "\(heading)：", with: ""))
                .font(.caption.bold()).multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)
                .padding(.horizontal, 3).padding(.bottom, 10)
                .opacity(0.4 + 0.6 * progress)
        }
        .frame(maxWidth: .infinity, minHeight: 92, alignment: .top)
        .background(.white.opacity(0.9), in: RoundedRectangle(cornerRadius: 12))
        .foregroundStyle(BookkeepingLessonPalette.ink)
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }

    private func tile(_ symbol: String, _ title: String, _ detail: String, active: Bool) -> some View {
        VStack(spacing: 6) {
            Image(systemName: symbol).font(.system(size: 23)).frame(height: 28)
            Text(title).font(.caption.bold()).multilineTextAlignment(.center)
            Text(detail).font(.caption2.weight(.medium)).multilineTextAlignment(.center)
        }
        .fixedSize(horizontal: false, vertical: true)
        .foregroundStyle(active ? .white : BookkeepingLessonPalette.teal)
        .padding(.horizontal, 5).padding(.vertical, 10).frame(maxWidth: .infinity, minHeight: 89)
        .background(active ? BookkeepingLessonPalette.teal : .white.opacity(0.88), in: RoundedRectangle(cornerRadius: 13))
        .scaleEffect(active ? 0.96 + 0.04 * progress : 1)
    }

    private func caption(_ text: String) -> some View {
        Text(text).font(.caption2.weight(.semibold)).foregroundStyle(BookkeepingLessonPalette.teal)
            .multilineTextAlignment(.center).fixedSize(horizontal: false, vertical: true)
    }

    private func result(_ text: String, color: Color = BookkeepingLessonPalette.teal) -> some View {
        Text(text).font(.subheadline.bold()).foregroundStyle(color).multilineTextAlignment(.center)
            .fixedSize(horizontal: false, vertical: true).scaleEffect(0.9 + 0.1 * progress)
    }

    private func moneyBar(_ title: String, amount: String, fraction: Double, color: Color) -> some View {
        VStack(spacing: 5) {
            HStack {
                Text(title)
                Spacer(minLength: 4)
                Text(amount).monospacedDigit()
            }
            .font(.caption.bold())
            GeometryReader { geometry in
                Capsule().fill(color.opacity(0.12))
                Capsule().fill(color).frame(width: geometry.size.width * fraction * progress)
            }.frame(height: 9)
        }
        .foregroundStyle(BookkeepingLessonPalette.ink)
    }

    private func periodRow(_ current: String, _ next: String) -> some View {
        VStack(spacing: 6) {
            HStack {
                Text("当期").frame(maxWidth: .infinity)
                Text("翌期").frame(maxWidth: .infinity)
            }.font(.caption2.bold())
            HStack(spacing: 0) {
                Text(current).padding(8).frame(maxWidth: .infinity, minHeight: 56)
                    .background(BookkeepingLessonPalette.teal.opacity(0.14))
                Text(next).padding(8).frame(maxWidth: .infinity, minHeight: 56)
                    .background(BookkeepingLessonPalette.gold.opacity(0.14))
            }
            .font(.caption.bold()).multilineTextAlignment(.center)
            .fixedSize(horizontal: false, vertical: true)
            .clipShape(RoundedRectangle(cornerRadius: 10))
        }
        .foregroundStyle(BookkeepingLessonPalette.teal)
    }
}

/// Preserve the bubble's final layout while revealing the line. Pausing reveals the full cue.
private struct BookkeepingLessonTypingText: View {
    let line: String
    let animated: Bool
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.accessibilityVoiceOverEnabled) private var voiceOverEnabled
    @State private var visibleCharacterCount = 0
    private var canType: Bool { animated && !reduceMotion && !voiceOverEnabled }

    var body: some View {
        let count = canType ? visibleCharacterCount : line.count
        (Text(String(line.prefix(count))) + Text(String(line.dropFirst(count))).foregroundColor(.clear))
            .accessibilityLabel(line)
            .transaction { $0.animation = nil }
            .onTapGesture { visibleCharacterCount = line.count }
            .task(id: canType) {
                guard canType else { return }
                for character in line.dropFirst(visibleCharacterCount) {
                    do { try await Task.sleep(nanoseconds: "、。！？!?…".contains(character) ? 140_000_000 : 35_000_000) }
                    catch { return }
                    guard !Task.isCancelled, visibleCharacterCount < line.count else { return }
                    visibleCharacterCount += 1
                }
            }
    }
}

enum BookkeepingLessonPalette {
    static let ink = Color(red: 0.16, green: 0.25, blue: 0.29)
    static let teal = Color(red: 0.04, green: 0.43, blue: 0.38)
    static let mint = Color(red: 0.91, green: 0.97, blue: 0.95)
    static let cream = Color(red: 1, green: 0.97, blue: 0.89)
    static let rose = Color(red: 0.79, green: 0.22, blue: 0.33)
    static let gold = Color(red: 0.68, green: 0.45, blue: 0.09)
}
