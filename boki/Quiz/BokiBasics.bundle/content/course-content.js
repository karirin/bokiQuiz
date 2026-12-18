// 簿記版「基礎から学ぶ」の教材設定（教材データ側）。
// ゲームシステム（course.js / hill-trail.js / lesson-builders.js）とは分離している。
//
// エリアは12個で固定。各エリアの教材は content/areaNN-*.js で
//   courseContent.areas[番号] = {title, stages}        // 第1エリアと同じ「ステージ形式」
//   courseContent.areas[番号] = {title, themes, cards} // IT版エリア2以降と同じ「カード形式」
// のどちらかで登録し、index.html に <script> を1行追加する。
// 登録していないエリアは「準備中」と表示され、入ってもエラーにならない。
// チャプター数の上限は第1エリア8、ほかのエリア5（IT版と同じ。保存IDと宝箱の番号を固定するため）。
// エリアを追加・変更したら content/manifest.json の chapters も合わせて更新する。
window.courseContent={
 exam:'日商簿記3級',
 // 説明役のキャラクター名。画像は lime.png（通常）と joy.png（喜び）。
 guide:{name:'電太くん'},
 // IT版の「身近なサイバー攻撃を知ろう」に当たる単独の導入レッスン。簿記版は未作成。
 opening:null,
 areas:Array.from({length:12},()=>null)
}
