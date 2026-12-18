// 教材データを組み立てる共通部品（ゲームシステム側）。
// IT版 meadow.js の stage/learn/q/order/boss と area-stages.js の buildAreaStages をそのまま切り出したもの。
// 教材ファイル（content/*.js）はここで定義した関数だけを使って courseContent に登録する。

// 1チャプター（ステージ）を、基礎・応用・復習の3レッスンに組み立てる。
// parts は5つ（学習4つ＋ボス1つ）。parts[0..2]が基礎、parts[3..4]が応用。
function stage(title,question,topic,[basic,applied,summary],parts,review){
 function combine(name,description,sections){
  const steps=sections.flatMap(section=>section.steps)
  const questions=steps.flatMap((q,i)=>q[2]==='intro'?[]:[i])
  return {title:name,summary:description,steps,questions,sections}
 }
 // Keep the saved first question, then revisit one question from each section.
 const reviewSteps=[review,...parts.map(part=>part.steps.find(q=>Number.isInteger(q[2])))]
 const lessons=[
  combine(basic,summary,parts.slice(0,3)),
  combine(applied,parts[4].summary,parts.slice(3)),
  {title,summary:title+'を復習しました。',steps:reviewSteps,questions:reviewSteps.map((_,i)=>i)}
 ]
 return {title,question,topic,parts,lessons}
}

// Correct choice is first in source. The renderer places it in a stable slot per question.
const courseBuilders=(()=>{
 // 四択（または三択）問題: [問題文, 選択肢, 正解番号, 解説, ヒント, 出典(任意)]
 const q=(prompt,choices,explanation,hint,source)=>{
  const item=[prompt,choices.split('|'),0,explanation,hint]
  if(source)item.push(source)
  return item
 }
 // 並べ替え問題（必殺技）: 選択肢3つを正しい順にタップする。key は正しい順の選択肢番号。
 const order=(prompt,choices,key,explanation)=>[prompt,choices.split('|'),key,explanation]
 // 説明（intro）と練習問題のまとまり。practice が3問なら1問目を説明の前に出す（IT版と同じ）。
 function learn(title,summary,question,text,diagram,...practice){
  const intro=[question,text,'intro']
  return {title,summary,goal:summary,diagram:diagram.split('|'),steps:practice.length===3?[practice[0],intro,...practice.slice(1)]:[intro,...practice]}
 }
 // チャプター最後のボス区間。
 function boss(title,summary,...steps){return {title,summary,goal:summary,steps}}
 // 説明画面に操作できる小さな実験を付ける（IT版のセルフレジの本数切り替えと同じ部品）。
 // options は [[ボタンの文字, 表示する文], ...]。selected は最初に選ぶ番号。
 function experiment(part,title,options,selected=0){
  return {...part,experiment:{title,options,selected}}
 }
 return {stage,q,order,learn,boss,experiment}
})()

// Each theme has five concepts. Keep the order aligned with the map and saved IDs.
// IT版のエリア2以降と同じ「カード形式」。rows は1テーマにつき5行:
// [用語, 意味, 確認問題, 選択肢(正解が先頭,|区切り), まとめ, ヒント]
function buildAreaStages(area,rows){
 return area.themes.map((theme,index)=>{
  const cards=rows.slice(index*5,index*5+5)
  function match(i,reverse){
   const [term,meaning,,,example]=cards[i]
   const choices=[0,1,3].map(offset=>cards[(i+offset)%cards.length][reverse?1:0])
   const prompt=reverse?term+'の説明はどれ？':meaning+'に当てはまるのはどれ？'
   return [prompt,choices,0,term+'は、'+meaning+'です。',example]
  }
  const parts=cards.map(([term,meaning,prompt,choices,summary,hint],i)=>{
   const [other,contrast]=cards[i===0?1:i-1]
   const steps=[
    [prompt,choices.split('|'),0,summary,hint],
    [term+'を覚えよう',summary,'intro'],
    match(i,true)
   ]
   if(i===3)steps.push(match(i,false))
   if(i===4)steps.push(match(0,false))
   return {title:theme.items[i],summary,diagram:[term,meaning,other,contrast],steps}
  })
  const titles=[theme.short+'の基礎',theme.short+'の応用',parts[2].summary]
  return stage(theme.short,theme.title,theme.short,titles,parts,match(4,false))
 })
}
