# ChatGPT用 簿記問題作成プロンプト

プロンプトを用途別に分割した。各`.txt`ファイルにはChatGPTへ送る本文だけが入っているため、ファイル全体をそのままコピーして使用できる。

## おすすめの実行順

1. `QuestionPrompts/01_grade3_closing.txt`
2. `QuestionPrompts/02_grade2_commercial_assets.txt`
3. `QuestionPrompts/03_grade2_corporate_tax_effect.txt`
4. `QuestionPrompts/04_grade2_branch_consolidation.txt`
5. `QuestionPrompts/05_grade2_cost_elements_overhead.txt`
6. `QuestionPrompts/06_grade2_cost_job_process.txt`
7. `QuestionPrompts/07_grade2_cost_standard_cvp.txt`

生成後、同じ会話で`QuestionPrompts/08_review_generated_questions.txt`を送ると、直前に生成された問題を検算できる。

## ファイルの役割

| ファイル | 作成する問題 | 問題数 |
|---|---|---:|
| `01_grade3_closing.txt` | 3級 決算・試算表・精算表・財務諸表 | 20 |
| `02_grade2_commercial_assets.txt` | 2級 有価証券・固定資産・リース・引当金・外貨 | 20 |
| `03_grade2_corporate_tax_effect.txt` | 2級 株式会社会計・配当・税効果会計 | 20 |
| `04_grade2_branch_consolidation.txt` | 2級 本支店会計・連結会計 | 20 |
| `05_grade2_cost_elements_overhead.txt` | 2級 材料費・労務費・経費・製造間接費 | 20 |
| `06_grade2_cost_job_process.txt` | 2級 個別原価計算・総合原価計算 | 20 |
| `07_grade2_cost_standard_cvp.txt` | 2級 標準原価計算・CVP・直接原価計算 | 20 |
| `08_review_generated_questions.txt` | 直前に生成した問題の検算・修正 | - |

3級の決算総合問題は139問追加済み。次に追加する場合は`02_grade2_commercial_assets.txt`から実行する。
