"""Build the category manifest and browser ChatGPT prompts, without generating questions."""
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DEST = ROOT / 'Docs/QuestionGeneration2026'
TOPICS = [
    ('grade3Foundation', 'g3-foundation', '3級 簿記の基本', '五要素、会計等式、取引の8要素、借方貸方、勘定残高、利益と純資産、BSとPL'),
    ('grade3Journal', 'g3-journal', '3級 仕訳基礎', '現金預金、商品売買、売掛金買掛金、手付金、仮払仮受、電子記録債権債務、給料預り金、訂正仕訳'),
    ('grade3Books', 'g3-books', '3級 帳簿・伝票', '主要補助簿、現金当座小口現金出納帳、売上仕入帳、売掛買掛元帳、商品有高帳の先入先出と移動平均、3伝票制、転記照合'),
    ('grade3BooksPractice', 'g3-books-practice', '3級 帳簿・伝票演習', '具体的な帳簿データの集計、転記誤り訂正、小口現金、商品有高帳、伝票の復元、売掛買掛残高照合'),
    ('grade3Closing', 'g3-closing', '3級 決算・財務諸表', '現金過不足、貯蔵品、貸倒引当金、減価償却、売上原価、前払前受未払未収、再振替、損益振替、BSPL'),
    ('grade3ClosingPractice', 'g3-closing-practice', '3級 決算・財務諸表演習', '複数の決算整理事項、修正前後の試算表、精算表、利益と期末残高、BSPLの総合計算'),
    ('grade2CommercialJournal', 'g2-journal', '2級商業 仕訳・取引処理', 'クレジット売上、収益認識、電子債権債務、有価証券、固定資産、引当金、外貨、株式、税率指定の税金'),
    ('grade2CommercialJournalPractice', 'g2-journal-practice', '2級商業 仕訳応用演習', '複合仕訳と訂正、資本的支出と修繕、固定資産売却、債権償却回収、研究開発ソフトウェア、賞与、株式発行費、外貨'),
    ('grade2CommercialAssets', 'g2-assets', '2級商業 資産・負債・外貨', '有価証券と償却原価、固定資産減価償却、2026年度の借手のファイナンスリース、引当金、外貨と為替予約'),
    ('grade2CommercialConsolidation', 'g2-consolidation', '2級商業 本支店・連結会計', '本支店未達事項、内部利益、投資と資本消去、のれん、非支配株主持分、債権債務配当消去、アップダウンストリーム、開始仕訳'),
    ('grade2CommercialBooks', 'g2-books', '2級商業 帳簿・伝票', '銀行勘定調整、固定資産有価証券補助簿、売掛買掛元帳、商品有高帳、伝票と総勘定元帳照合'),
    ('grade2CommercialBooksPractice', 'g2-books-practice', '2級商業 帳簿・伝票応用演習', '転記漏れ重複と差異原因、伝票復元、電子債権記録、銀行勘定の会社側修正と未達事項の区別'),
    ('grade2CommercialClosing', 'g2-closing', '2級商業 決算・財務諸表', '税効果、その他有価証券、棚卸減耗低価法、引当金、減価償却、見越繰延、法人税、利益段階'),
    ('grade2CommercialComprehensive', 'g2-comprehensive', '2級商業 商業簿記総合', '複数取引の決算整理、株式会社会計、税効果、売上原価、利益と貸借一致、有価証券固定資産引当金'),
    ('grade2CostFoundation', 'g2-cost-foundation', '2級工業 標準原価・CVP分析', '材料労務間接費標準、価格数量賃率時間差異、損益分岐点、目標利益、貢献利益、安全余裕、営業レバレッジ'),
    ('grade2CostManagement', 'g2-cost-management', '2級工業 原価管理・予算分析', '固定変動予算、予算許容額、予算操業度能率差異、材料労務、原価分類、販売生産材料予算'),
    ('grade2CostOverhead', 'g2-cost-overhead', '2級工業 製造間接費・原価計算', '材料賃金経費、予定配賦、個別総合部門組別等級別原価、平均先入先出の完成品換算量、正常仕損の負担と発生点の条件'),
    ('grade2CostDirect', 'g2-cost-direct', '2級工業 直接・部門別原価計算', '直接原価の貢献利益とセグメント利益、全部原価との固定費調整、在庫評価、部門別原価と補助部門配賦率'),
    ('practicalTaxFoundation', 'practical-foundation', '実務 税務・会社法基礎', '会計利益と所得、益金損金、申告、税金、資本と会社法、電子保存、インボイスの基礎'),
    ('practicalTax', 'practical-tax', '実務 税務実務', '法人所得消費税、申告調整、2026年インボイス改正、電子取引、所得区分、源泉徴収'),
    ('practicalCorporate', 'practical-corporate', '実務 法人税・会社法演習', '防衛特別法人税、申告調整、交際費寄附金、資本金配当準備金株主総会、内部統制保存'),
]

def main():
    baseline = json.loads((DEST / 'manifest.json').read_text())
    by_route = {x['route']: x for x in baseline}
    manifest = []
    for route, slug, title, topics in TOPICS:
        item = dict(route=route, slug=slug, title=title, topics=topics,
                    file=by_route[route]['file'],
                    before=by_route[route]['before'], target=by_route[route]['before'] + 100)
        manifest.append(item)
        if route.startswith('practical'):
            scope = ('2026年10月8日時点の法令を国税庁・e-Govの一次資料で確認。制度の適用日、対象者、事業年度、期間、例外を明記。'
                     '未登録事業者からの対象仕入れの経過控除は2026年10月から70％で、改正前予定の50％を使用しない。'
                     '防衛特別法人税は2026年4月1日以後開始事業年度。将来適用制度はその年度を明示。検定問題とは分離した実務教材です。')
        else:
            scope = ('https://www.kentei.ne.jp/bookkeeping/35697-2 で2026年度現行出題区分を確認。'
                     '2027年度の新範囲や新リース基準を混在させない。指定級の範囲を守る。税率が必要な計算は問題文で指定する。')
        prompt = f'''日商簿記学習アプリへ追加する「{title}」の完全オリジナル4択問題を100問作成してください。
対象論点：{topics}。
知識、仕訳、基本計算、複合判断の難度と論点を分散し、金額だけ変えた同型問題の水増しを避ける。公式問題・市販教材・Web記事の転載や言い換えは禁止。
{scope}
各問はJSONオブジェクト {{"id":"boki-chatgpt-20261007-{slug}-001","question":"問題文","choices":["選択肢1","選択肢2","選択肢3","選択肢4"],"correctAnswerIndex":0,"explanation":"具体的な理由と必要な計算過程。2〜4文"}}。
ID末尾001〜100で一意。単一正解4択。正解位置0〜3は各25問。意味のある誤答にする。月割、期首残高、償却方法、原価計算方法、仕損負担などの必要条件を明記。全100問を独立に解き直し、計算・仕訳・解説の整合、一意性、重複、範囲逸脱を検証して修正。
完成したUTF-8 JSON配列を {slug}-100.json に保存してください。ファイルに加え、同じ100問全件のJSON配列をコードブロック1個として回答本文に全文出力してください。ダウンロードが不調なため本文のJSONは必須です。省略不可。前置き不要。最後に件数・分布・出典・検証結果のみ短く報告してください。
'''
        (DEST / 'prompts' / f'{slug}.txt').write_text(prompt)
    (DEST / 'manifest.json').write_text(json.dumps(manifest, ensure_ascii=False, indent=2) + '\n')
    print(f'Prepared {len(manifest)} prompts; target +{len(manifest) * 100} questions')

if __name__ == '__main__':
    main()
