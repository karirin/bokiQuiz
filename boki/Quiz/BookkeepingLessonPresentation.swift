import Foundation

/// Short scene captions complement the full bookkeeping explanations.
struct BookkeepingLessonPresentation {
    let title: String
    let labels: [String]
    let cues: [String]
    let takeaway: String

    static func lesson(for topic: String) -> Self? {
        switch topic {
        case "journal": return .init(title: "ひとつの取引を、左右に記録", labels: ["取引", "分類", "仕訳"],
            cues: ["増えたものと減ったものを探すのじゃ", "資産の増加は左、減少は右じゃ", "借方と貸方は同じ金額になるのじゃ"],
            takeaway: "資産の増加は借方、減少は貸方。借方合計と貸方合計は一致します。")
        case "merchandise": return .init(title: "仕入れ・売上・返品を見てみよう", labels: ["仕入", "売上", "返品"],
            cues: ["後で払う義務は買掛金じゃ", "後で受け取る権利は売掛金じゃ", "返品した分は、元の仕訳を逆にするのじゃ"],
            takeaway: "三分法では仕入・売上で記録。掛取引の返品は、該当する元の仕訳を逆にします。")
        case "notes": return .init(title: "手形は、受け取る権利と払う義務", labels: ["受取", "振出", "決済"],
            cues: ["受取手形は資産の仲間じゃ", "支払手形は負債の仲間じゃ", "入金されたら受取手形を減らすのじゃ"],
            takeaway: "受取手形は資産、支払手形は負債。決済された手形は帳簿から減らします。")
        case "cashShortage": return .init(title: "現金の差額、その行き先は？", labels: ["比較", "仮記録", "決算"],
            cues: ["帳簿より実際の現金が1,000円少ないのう", "まず帳簿を実際の有高に合わせるのじゃ", "決算でも不明な不足分は雑損じゃ"],
            takeaway: "原因不明の差額は現金過不足。決算時も不明なら、不足は雑損、超過は雑益です。")
        case "allowance": return .init(title: "引当金は、足りない分を補充", labels: ["必要額", "差額", "仕訳"],
            cues: ["売掛金の2％は10,000円じゃ", "すでにある3,000円を引くのじゃ", "追加する7,000円だけを記録するのじゃ"],
            takeaway: "差額補充法の繰入額＝必要な貸倒引当金−決算整理前の貸方残高。この例は7,000円。")
        case "depreciation": return .init(title: "使う期間に、費用を分けよう", labels: ["条件", "配分", "仕訳"],
            cues: ["120,000円を5年間で使う例じゃ", "定額法では1年分が24,000円じゃ", "間接法では累計額を増やすのじゃ"],
            takeaway: "定額法の年額＝（取得原価−残存価額）÷耐用年数。期中取得は使用月数も確認します。")
        case "costOfSales": return .init(title: "売れた商品の原価だけを残そう", labels: ["合計", "在庫", "原価"],
            cues: ["期首の商品と当期の仕入を足すのじゃ", "売れ残った期末商品は除くのじゃ", "売上原価は290,000円じゃ"],
            takeaway: "売上原価＝期首商品棚卸高＋当期商品仕入高−期末商品棚卸高。")
        case "accruals": return .init(title: "お金の時期と、発生した期間", labels: ["期間", "前払", "未払", "収益"],
            cues: ["当期分か翌期分かを確かめるのじゃ", "支払済みでも翌期分は当期から除くのじゃ", "未払いでも当期分は費用にするのじゃ", "収益も、発生した期間に合わせるのじゃ"],
            takeaway: "前払費用・未収収益は資産。未払費用・前受収益は負債。費用・収益を当期分に合わせます。")
        case "advances": return .init(title: "商品より先に、お金が動いたら", labels: ["支払側", "受取側", "引渡し"],
            cues: ["先に払った側は前払金じゃ", "先に受け取った側は前受金じゃ", "商品を渡したら前払金・前受金を精算じゃ"],
            takeaway: "商品の手付金は、支払側が前払金、受取側が前受金。期間調整の前払費用・前受収益と区別します。")
        case "breakeven": return .init(title: "お店は、何個売れば利益ゼロ？", labels: ["残る分", "数量", "分岐点"],
            cues: ["1個売ると固定費に回せるのは400円じゃ", "80,000円を400円ずつ回収するのじゃ", "200個で売上と総費用が同じじゃ"],
            takeaway: "損益分岐点の数量＝固定費÷1個当たり限界利益。この例は80,000÷400＝200個。")
        default: return nil
        }
    }
}
