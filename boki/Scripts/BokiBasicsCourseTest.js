// course.js の末尾に差し込んで、ヘッドレスChromeでサンプル教材の流れを確認する。
// Run: node boki/Scripts/test-boki-basics-course.mjs
;(async()=>{
const log=[]
try{
const ok=(test,msg)=>{if(!test)throw Error(msg)}
const tap=(q,parent=document)=>{const b=parent.querySelector(q);ok(b&&!b.disabled,'missing '+q+' in '+s.page+' chapter '+chapter+' lesson '+s.id+' step '+s.pos);b.click()}
const act=name=>tap('[data-go="'+name+'"]',screen)
const text=()=>screen.textContent
const settle=async()=>{for(let n=0;n<40&&(busy||screen.inert);n++)await wait(25)}
const banned=['ITパスポート','平成28年','サイバー攻撃','セルフレジ','フィッシング','ライムの解説','ライムと学ぶ']
const clean=where=>{for(const word of banned)ok(!document.body.textContent.includes(word),'IT text "'+word+'" on '+where)}

// --- エリア一覧
ok(s.page==='areas','starts on area list')
ok(screen.querySelectorAll('.catalog .row').length===12,'12 areas')
ok($('.directoryHead span').textContent==='日商簿記3級','exam label')
ok(text().includes('簿記のはじまり')&&text().includes('0 / 2 完了'),'area 1 status')
ok(screen.querySelectorAll('.catalog .row').length-[...screen.querySelectorAll('.catalog .row')].filter(r=>r.textContent.includes('準備中')).length===1,'11 areas in preparation')
clean('areas')
log.push('areas')

// --- 教材のない11エリアに入ってもエラーにならない
for(let i=11;i>=1;i--){
 act('area-'+i)
 ok(area===i&&s.page==='list'&&$('.pathHead h2').textContent===areas[i].name,'enter empty area '+i)
 ok(!screen.querySelector('.tile')&&$('.launch').textContent.includes('準備中'),'empty area placeholder '+i)
 ok(!$('.staminaBadge'),'no stamina on empty area '+i)
 window.showCourseAreas()
 ok(s.page==='areas','back to areas from '+i)
}
log.push('empty areas')

// --- 第1エリア
act('area-0')
ok(area===0&&s.page==='list','area 0')
const tiles=()=>[...screen.querySelectorAll('.tile')].reverse()
ok(tiles().length===2,'two lessons on the map')
ok(screen.querySelectorAll('.chestStep.locked').length===1,'one locked chest')
ok(tiles()[1].classList.contains('locked'),'lesson 2 locked first')
ok(JSON.parse(window.lastProgress).version==='boki3-1','progress version')

// レッスン1：説明 → 問題 → 不正解 → 解説 → 解き直し → クリア
const missed=new Set()
let sawWrong=false,sawRight=false,sawHint=false,sawExperiment=false,sawGuide=false
async function play(mode='learn'){
 for(let n=0;n<200&&s.page==='lesson';n++){
  const q=sequence(s)[s.pos]
  if(q[2]==='intro'){
   ok($('.guideCard .lchat img[alt="'+guideName+'"]'),'guide card '+s.pos)
   sawGuide=true
   const e=$('.experiment')
   if(e){
    const buttons=e.querySelectorAll('button')
    buttons[0].click()
    ok(e.querySelector('output').textContent.includes('10,000円'),'experiment output')
    sawExperiment=true
   }
   act('next');continue
  }
  if(Array.isArray(q[2])){
   for(const i of q[2])act('pick'+i)
   act('grade')
  }else{
   const key='c'+chapter+'l'+s.id+'p'+s.pos
   const wrong=mode==='gameOver'||(mode==='learn'&&!missed.has(key)&&!s.review)
   if(!wrong&&!s.hint&&$('[data-go=hint]')&&!sawHint){
    act('hint')
    ok(text().includes(q[4]),'hint text')
    sawHint=true
    act('hint')
   }
   const pick=wrong?q[1].findIndex((_,i)=>i!==q[2]):q[2]
   if(wrong)missed.add(key)
   act('pick'+pick)
   await settle()
   if(s.page==='gameOver')return
   ok(text().includes(wrong?'不正解':'正解'),'feedback '+key)
   ok(text().includes(q[3]),'explanation '+key)
   if(wrong)sawWrong=true;else sawRight=true
   if(!wrong&&!s.review&&sequence(s)[s.pos+1]?.[2]==='intro')ok(text().includes(guideName+'と学ぶ'),'guide button label')
  }
  await settle()
  if(s.page==='gameOver')return
  act('next')
  await settle()
 }
}
act('start-0')
ok(s.page==='lesson'&&s.id===0,'lesson 1 opened')
ok(stamina.count===4,'stamina spent once')
await play()
ok(sawWrong&&sawRight&&sawHint&&sawExperiment&&sawGuide,'saw full lesson flow')
ok(s.page==='result'&&$('.courseVictory'),'lesson 1 clear panel')
ok(!$('.winRewards div'),'no production reward rows in development')
clean('lesson 1')
act('toMap')
await settle()
ok(s.page==='list'&&countDone(0)===1,'lesson 1 saved as done')
ok($('.chestStep.ready'),'chest ready after lesson 1')
log.push('lesson 1')

// 宝箱（ネイティブ側の応答はテストで true）
act('gift-0')
await settle();await wait(50)
ok(record(0).claimed===true&&$('.chestStep.done'),'chest opened')
ok(JSON.parse(window.lastProgress).progress[0].claimed===true,'chest saved')
log.push('treasure')

// レッスン2：中盤の説明＋ボス区間（並べ替え）
selectTile(1,false)
act('start-1')
ok(s.page==='lesson'&&s.id===1,'lesson 2 opened')
await play()
ok(s.page==='result','lesson 2 clear')
act('toMap')
await settle()
ok(countDone(0)===2&&totalDone()===2,'both lessons done')
ok($('[data-go=finish]'),'area finish button')
act('finish')
ok(s.page==='finish'&&text().includes('全2レッスン完了'),'area completion page')
log.push('lesson 2')

// 復習
act('recall-0')
ok(s.page==='lesson'&&s.id===reviewID,'review opened')
await play('review')
ok(s.page==='result'&&record(0).reviewed,'review completed')
act('list')
log.push('review')

// 学習内容の確認（エリア一覧の下にある）
window.showCourseAreas()
ok(s.page==='areas'&&text().includes('2 / 2 完了'),'area 1 progress on list')
act('flow')
ok(s.page==='flow'&&screen.querySelectorAll('.lcell').length===4,'flow page')
act('list')

// ゲームオーバー → やり直し
selectTile(0,false)
act('start-0')
await play('gameOver')
ok(s.page==='gameOver'&&text().includes('ゲームオーバー'),'game over')
act('again')
ok(s.page==='lesson'&&s.health===s.maxHealth,'retry restores HP')
act('menu')
act('list')
ok(s.page==='list','back to map from battle menu')
log.push('game over')

// 再開：保存した進捗からもう一度読み込める形か
const saved=JSON.parse(window.lastProgress)
ok(saved.area===0&&saved.version==='boki3-1'&&saved.progress[0].done===2,'resume payload')
clean('end')
document.body.insertAdjacentHTML('beforeend','<pre id="testResult">PASS boki '+log.join(',')+' chapters='+stages.map(l=>l?.length??0).join('/')+' opening='+!!openingTopic+'</pre>')
}catch(error){
 document.body.insertAdjacentHTML('beforeend','<pre id="testResult">FAIL '+log.join(',')+' :: '+(error.stack||error)+'</pre>')
}
})()
