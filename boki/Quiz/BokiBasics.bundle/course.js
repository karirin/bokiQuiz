
(()=>{
// 教材（エリアのタイトル・テーマ・レッスン）は content/ 配下で定義する。
// このファイルはIT版と同じゲームシステム（マップ・バトル・保存）だけを持つ。
const courseContent=window.courseContent??{areas:[]}
const guideName=courseContent.guide?.name||'電太くん'
const root=document.getElementById('lime-first-course')
const screen=document.getElementById('lime-screen')
const parts={
  paw:'M6 10a2 2.5 0 1 1-4 0 2 2.5 0 1 1 4 0ZM11 5a2 2.5 0 1 1-4 0 2 2.5 0 1 1 4 0ZM17 5a2 2.5 0 1 1-4 0 2 2.5 0 1 1 4 0ZM22 10a2 2.5 0 1 1-4 0 2 2.5 0 1 1 4 0ZM6 16Q12 5 18 16C21 21 17 22 12 20 7 22 3 21 6 16Z',
  map:'M2 6 9 3 15 6 22 3V18L15 21 9 18 2 21ZM9 3V18M15 6V21',
  house:'M3 11 12 3 21 11M5 10V21H10V15H14V21H19V10',
  menu:'M3 6h18M3 12h18M3 18h18',
  close:'M5 5l14 14M19 5 5 19',
  restart:'M4 4v6h6M4 10a8.5 8.5 0 1 1 .8 6',
  list:'M4 6h.5M4 12h.5M4 18h.5M9 6h11M9 12h11M9 18h11',
  book:'M3 5q5-2 9 1 4-3 9-1v15q-5-2-9 0-4-2-9 0ZM12 6v14',
  arrow:'m9 5 7 7-7 7',back:'m15 5-7 7 7 7',
  ok:'m5 12 4.5 4.5L19 7',play:'M7 4 20 12 7 20Z',
  lock:'M7 10V7a5 5 0 0 1 10 0v3M5 10h14v11H5ZM12 14v3',
  cup:'M6 4h12v5a6 6 0 0 1-12 0ZM6 5H2q0 7 5 7M18 5h4q0 7-5 7M12 15v5M7 21h10',
  pc:'M3 4h18v13H3ZM12 17v4M8 21h8M3 8h18',
  server:'M3 4h18v6H3ZM3 14h18v6H3ZM7 7h1M7 17h1',
  globe:'M21 12a9 9 0 1 0-18 0 9 9 0 1 0 18 0ZM3 12h18M12 3Q4 12 12 21 20 12 12 3',
  photo:'M3 4h18v16H3ZM3 17l5-5 3 3 4-5 6 7M8 8h.1',
  find:'M17 10a7 7 0 1 0-14 0 7 7 0 1 0 14 0ZM15 15l6 6'
}
const icon=k=>'<svg class="lglyph" viewBox="0 0 24 24" aria-hidden="true" fill="'+(k==='play'?'currentColor':'none')+'" stroke="currentColor" stroke-linecap="round" stroke-linejoin="round" stroke-width="2">'+ '<path d="'+parts[k]+'"/></svg>'
const pet=(jump=false)=>'<span class="lpet">'+document.getElementById(jump?'lime-joy':'lime-wave').innerHTML+'</span>'
const button=(act,content,cls='',disabled=false)=>'<button type="button" data-go="'+act+'" class="cursor-interaction '+cls+'" '+(disabled?'disabled':'')+'>'+content+'</button>'
const talk=(line,joy=false)=>'<div class="lchat">'+pet(joy)+'<div class="lsay">'+line+'</div></div>'
const foot=(act,txt,secondary='',off=false)=>'<div class="lfoot">'+button(act,txt+(!off?icon('arrow'):''),'lprimary',off)+secondary+'</div>'
// Selection belongs to the app, independently of lesson progress and retries.
function courseCompanion(value){
 const name=value?.name||'電太くん'
 const normal=value?.idle||'bird.png'
 const label=document.createElement('span')
 label.textContent=value?.skillTitle||''
 const skillTitle=label.innerHTML
 label.textContent=name
 root.style.setProperty('--pet','url("'+normal+'")')
 root.style.setProperty('--launch','url("'+(value?.strike||value?.idle||'illustration15.png')+'")')
 return {skill:value?.skill||'',skillTitle,hasGauge:value?.hasGauge,initialShield:value?.initialShield||0,
         name:label.innerHTML.replaceAll('"','&quot;'),
         maxHealth:validMaxHealth(value?.maxHealth)?value.maxHealth:100,
         attack:Number.isSafeInteger(value?.attack)&&value.attack>0?value.attack:20}
}
let companion=courseCompanion(window.courseCompanion)
const sequence=d=>lessons[d.id]?.steps
const appliedID=1
let reviewID=2
const firstPosition=id=>lessons[id].showOpening?0:lessons[id].questions[0]
const isBattle=id=>id>=0&&id<reviewID
const questionCounter=pos=>{
 const {questions}=lessons[s.id]
 return (questions.indexOf(pos)+1)+' / '+questions.length
}
const units=q=>q[2]==='intro'?0:Array.isArray(q[2])?3:1
const power=q=>units(q)*companion.attack
function validMaxHealth(hp){return Number.isInteger(hp)&&hp>0&&hp<=1000000}

const areas=[
  {
    "name": "赤い風車の丘",
    get art(){return windmillArtwork()},
    "foe": "dragon.png"
  },
  {
    "name": "森の小道",
    get art(){return areaArtwork('forest')},
    seasonal:'forest',
    enemies:[
      'ふたばスライム','どんぐりバチ','アンテナウサギ','赤かさの小人','若葉の甲虫騎士',
      '水晶マイマイ','木の実リス','光のホタル','鍵守アライグマ','苔岩グマ',
      '木の実の妖精','速達ツバメ','葉隠れガエル','疾風イタチ','雷の白オオカミ',
      '郵便バト','ポストミミック','三日月コウモリ','花びらガ','魔術師フクロウ',
      '雲ヒツジ','水晶クラゲ','金雲トビウオ','星空ヤマネコ','森の守り竜'
    ].map((name,i)=>({
      name,sprite:'forestEnemy'+String(i+1).padStart(2,'0'),
      rank:i===14?'中ボス':i===24?'ボス':''
    }))
  },
  {
    "name": "砦",
    get art(){return areaArtwork('fortress')},
    seasonal:'fortress',
    enemies:areaEnemies('fortress',[
      '赤羽のかぶと兵','青盾アルマジロ','たいまつ小鬼','旗のおばけ','大砲イノシシ',
      '重装隊長サイガ','石像ガーゴイル','槍兵コケッコ','夕鐘の精','獅子王レオン'
    ])
  },
  {
    "name": "鉱山",
    get art(){return areaArtwork('mine')},
    seasonal:'mine',
    enemies:areaEnemies('mine',[
      '採掘ヒヨコ','紫水晶グモ','爆弾ゴブリン','青鉱石ガニ','すす玉',
      'ドリルモグラ','緑水晶サソリ','トロッコミミック','宝石ウサギ','溶岩巨人ガルド'
    ])
  },
  {
    "name": "水の都",
    get art(){return areaArtwork('canal')},
    seasonal:'canal',
    enemies:areaEnemies('canal',[
      'しずくの精','水兵ラッコ','桜貝の妖精','ハスの子ガモ','スミタコ',
      '剣士カジキマル','珊瑚のタツノコ','灯りアンコウ','白鳥の魔女','海竜王ネレウス'
    ])
  },
  {
    "name": "魔法の図書館",
    get art(){return areaArtwork('library')},
    seasonal:'library',
    "foe": "illustration27.png"
  },
  {
    "name": "工房",
    get art(){return areaArtwork('workshop')},
    seasonal:'workshop',
    "foe": "illustration29.png"
  },
  {
    "name": "城下町",
    get art(){return areaArtwork('castleTown')},
    seasonal:'castleTown',
    "foe": "illustration31.png"
  },
  {
    "name": "商人の街",
    get art(){return areaArtwork('market')},
    seasonal:'market',
    "foe": "illustration33.png"
  },
  {
    "name": "王国",
    get art(){return areaArtwork('kingdom')},
    seasonal:'kingdom',
    "foe": "illustration35.png"
  },
  {
    "name": "未来都市",
    get art(){return areaArtwork('future')},
    seasonal:'future',
    "foe": "illustration37.png"
  },
  {
    "name": "天空の城",
    get art(){return areaArtwork('skyCastle')},
    seasonal:'skyCastle',
    "foe": "illustration39.png"
  }
]
// 教材側のタイトルとテーマを冒険の舞台に重ねる。未作成のエリアは「準備中」になる。
areas.forEach((a,i)=>{
 const c=courseContent.areas?.[i]??null
 a.title=c?.title||'教材準備中'
 a.themes=c?.themes??[]
})
// Each area owns a fixed block of chapter slots (IT版と同じ: 第1エリア8、以降5).
// Saved topic IDs, chests and stamina admissions stay stable when material is added later.
const areaSlots=areas.map((_,i)=>i===0?8:5)
const areaOffsets=areaSlots.map((_,i)=>areaSlots.slice(0,i).reduce((a,b)=>a+b,0))
const stages=areas.map((a,i)=>{
 const c=courseContent.areas?.[i]
 const list=c?.stages??(c?.cards?buildAreaStages(a,c.cards):null)
 return list?.length?list.slice(0,areaSlots[i]):undefined
})
const meadowStages=stages[0]??[]
const allChapters=[]
stages.forEach((list,i)=>list?.forEach((c,j)=>{allChapters[areaOffsets[i]+j]=c}))
// Keep the same admission IDs as the IT layout: two per hill chapter, five per later topic.
const admissionBase=group=>group<areaSlots[0]?group*2:areaSlots[0]*2+(group-areaSlots[0])*5
const admissionCount=admissionBase(areaOffsets.at(-1)+areaSlots.at(-1))
const areaLessons=areas.map((a,i)=>{
 if(!stages[i])return a.themes.flatMap(t=>t.items.map(title=>({title})))
 return stages[i].flatMap(c=>{
  const group=allChapters.indexOf(c),base=admissionBase(group)
  return c.lessons.slice(0,-1).map((l,id)=>({
   group,id,title:l.title,admission:base+(i===0?id:id*3)
  }))
 })
})
// Reserve a separate progress key outside the numbered treasure and stamina IDs.
// 導入レッスンは教材側で courseContent.opening を定義したときだけ使う。
const openingGroup=1000
const openingTopic=courseContent.opening??null
if(openingTopic){
 allChapters[openingGroup]=openingTopic
 areaLessons[0].unshift({group:openingGroup,id:0,title:openingTopic.title,admission:null})
}
const hasChest=group=>group!==openingGroup
const playable=()=>!!stages[area]
const groups=()=>courseLessons.filter(l=>l.id===0).map(l=>l.group)
const chestAfter=1
const chestNumber=group=>courseLessons.findIndex(l=>l.group===group)+chestAfter
let area,courseLessons,totalLessons
function selectArea(index){
 area=index
 courseLessons=areaLessons[index]
 totalLessons=courseLessons.length
}
const lessonIndex=()=>courseLessons.findIndex(l=>l.group===chapter&&l.id===s.id)
const lessonLabel=()=>s.id===reviewID?'復習':'レッスン '+(lessonIndex()+1)
const digits=n=>String(n).padStart(2,'0')
let guidedOpening=false
const homeBridge=window.webkit?.messageHandlers?.courseHome
const courseVersion='boki3-1'
const saved=window.courseState
const sameCourse=saved?.version===courseVersion
const progress=sameCourse?saved.progress??{}:{}
let chapter=0, current, lessons, hints
function selectChapter(i){
 chapter=i
 current=allChapters[i]
 lessons=current.lessons
 reviewID=lessons.length-1
 hints=current.hints??lessons.map(l=>l.steps.map(q=>q[4]??''))
}
const savedChapter=sameCourse?saved.chapter:0
let homeArea=sameCourse&&Number.isInteger(saved.area)&&areas[saved.area]?saved.area:0
selectArea(homeArea)
// A saved area may have no material yet. Fall back to the first written chapter.
const firstChapter=areaLessons.flat().find(l=>Number.isInteger(l.group))?.group??0
selectChapter(groups().includes(savedChapter)?savedChapter:courseLessons[0]?.group??firstChapter)
const record=i=>i===chapter?s:progress[i]
const countDone=i=>record(i)?.done??0
const completed=l=>l.id<countDone(l.group)
const totalDone=()=>courseLessons.filter(completed).length
function firstRemaining(){
 return courseLessons.findIndex(l=>!completed(l))
}
function switchContent(i){
 if(i===chapter)return
 save()
 selectChapter(i)
 s=restore({privateContent:progress[i]})
}
// The timer and lesson admissions share the same per-user save as progress.
const capacity=5, refillMs=3*60*60*1000
let unlimited=window.courseUnlimited===true
function restoreStamina(data){
 const valid=Number.isInteger(data?.count)&&data.count>=0&&data.count<=capacity
 const count=valid?data.count:capacity
 const next=count===capacity?null:Number.isSafeInteger(data.next)&&data.next>0?data.next:Date.now()+refillMs
 return {count,next,started:Array.isArray(data?.started)?[...new Set(data.started.filter(i=>Number.isInteger(i)&&i>=0&&i<admissionCount))]:[]}
}
const stamina=restoreStamina(sameCourse?saved.stamina:null)
function recover(now=Date.now()){
 if(stamina.next===null||now<stamina.next)return
 const due=1+Math.floor((now-stamina.next)/refillMs)
 stamina.count=Math.min(capacity,stamina.count+due)
 stamina.next=stamina.count===capacity?null:stamina.next+due*refillMs
}
function showStaminaCost(){
 root.querySelector('.staminaCost')?.remove()
 const notice=document.createElement('div')
 notice.className='staminaCost'
 notice.setAttribute('role','status')
 notice.innerHTML=bolt+'スタミナ <b>'+ (stamina.count+1)+' → '+stamina.count+'</b><strong>−1</strong>'
 const slots=Array.from({length:capacity},(_,i)=>
   '<i class="'+(i<stamina.count?'filled':i===stamina.count?'spent':'')+'"></i>')
 notice.insertAdjacentHTML('beforeend','<span class="costGauge" aria-hidden="true">'+slots.join('')+'</span>')
 if(!reduced.matches){
   const burst=notice.querySelector('.spent')
   for(let n=0;n<12;n++){
     const spark=document.createElement('span')
     spark.style.setProperty('--angle',n*30+10+'deg')
     burst.append(spark)
   }
 }
 root.append(notice)
 setTimeout(()=>notice.remove(),1800)
}
function admit(index){
 const state=lessonState(index)
 if(state==='locked'||state==='preview')return false
 if(courseLessons[index].admission===null||state==='done'||stamina.started.includes(courseLessons[index].admission))return true
 if(state==='ready'&&!unlimited){
  recover()
  if(!stamina.count){showStamina();return false}
  if(stamina.count===capacity)stamina.next=Date.now()+refillMs
  stamina.count--
  showStaminaCost()
  if(stamina.count===2)prepareReward()
 }
 stamina.started.push(courseLessons[index].admission)
 return true
}
const bolt='<svg aria-hidden="true" viewBox="0 0 24 24"><path d="M14 2 4 14h7l-1 8 10-13h-7z" fill="#ffca32" stroke="#ae5b05" stroke-width="1.7" stroke-linejoin="round"/></svg>'
const staminaText=()=>unlimited?'無制限':stamina.count+' / '+capacity
let watching=false
let refillTimer
function scheduleRefill(){
 clearTimeout(refillTimer)
 if(stamina.next!==null&&!unlimited&&($('.staminaBadge')||s.page==='home'))
  refillTimer=setTimeout(refreshStamina,Math.max(1,Math.min(refillMs,stamina.next-Date.now())))
}
function refreshStamina(){
 recover()
 if(s.page==='home')publishHome()
 const badge=$('.staminaBadge b')
 if(badge&&badge.textContent!==staminaText()){
  badge.textContent=staminaText()
  const gauge=badge.parentElement.querySelector('.badgeGauge')
  gauge.hidden=unlimited
  Array.from(gauge.children).forEach((slot,i)=>slot.classList.toggle('full',i<stamina.count))
  badge.parentElement.setAttribute('aria-label','スタミナ '+staminaText())
 }
 scheduleRefill()
 const dialog=$('.staminaPanel[open]')
 if(!dialog)return
 const left=stamina.next===null?0:Math.max(0,Math.ceil((stamina.next-Date.now())/1000))
 const clock=[Math.floor(left/3600),Math.floor(left/60)%60,left%60].map(digits).join(':')
 const full=stamina.count===capacity
 const amount=Math.min(2,capacity-stamina.count)
 const title=unlimited?'スタミナ無制限':!stamina.count?'スタミナが足りません':'スタミナ'
 const text=unlimited?'何度でもレッスンを始められます。':'新しいレッスンを始めると1使います。<br>復習や再挑戦には使いません。'
 const html='<h2>'+title+'</h2><strong>'+bolt+staminaText()+'</strong>'+
   (unlimited?'':'<div class="staminaSlots">'+Array.from({length:capacity},(_,i)=>'<i class="'+(i<stamina.count?'filled':'')+'"></i>').join('')+'</div>')+
   '<p>'+text+'</p>'+(unlimited?'':'<p>3時間ごとに1回復します。<br>'+(full?'満タンです':'次の回復まで <time>'+clock+'</time>')+'</p>')
 const info=dialog.querySelector('.staminaInfo')
 if(info.dataset.state!==title+staminaText()){
  info.dataset.state=title+staminaText()
  info.innerHTML=html
 }else if(info.querySelector('time'))info.querySelector('time').textContent=clock
 const ad=dialog.querySelector('[data-go=watch]')
 ad.hidden=unlimited||full
 ad.disabled=watching
 const label=watching?'広告を準備中':'広告を見て'+amount+'回復'
 if(ad.textContent!==label)ad.textContent=label
}
function prepareReward(){
 if(!unlimited&&stamina.count<capacity&&!watching)
  window.webkit?.messageHandlers?.courseReward?.postMessage('prepare')?.catch(()=>{})
}
function showStamina(){
 if($('.staminaPanel[open]'))return
 $('.staminaPanel')?.remove()
 screen.insertAdjacentHTML('beforeend','<dialog class="staminaPanel" aria-label="スタミナ"><div class="staminaInfo"></div>'+
   '<p role="status"></p>'+button('watch','','lprimary')+button('closeStamina','閉じる','lsecondary')+'</dialog>')
 const dialog=$('.staminaPanel')
 dialog.addEventListener('close',()=>{clearInterval(timer);dialog.remove()},{once:true})
 dialog.showModal()
 reportDialog(dialog,'basicsStamina')
 refreshStamina()
 prepareReward()
 const timer=setInterval(()=>{
  if(!dialog.isConnected){clearInterval(timer);return}
  refreshStamina()
 },1000)
}
async function watchReward(){
 recover()
 if(watching||unlimited||stamina.count===capacity)return
 watching=true
 refreshStamina()
 const status=$('.staminaPanel [role=status]')
 status.textContent=''
 let earned=false
 try{earned=await window.webkit?.messageHandlers?.courseReward?.postMessage('watch')===true}catch{}
 watching=false
 recover()
 if(earned){
  const amount=Math.min(2,capacity-stamina.count)
  stamina.count+=amount
  if(stamina.count===capacity)stamina.next=null
  save()
  status.textContent=amount?'スタミナが'+amount+'回復しました':'スタミナは満タンです'
 }else{
  status.textContent='広告の視聴が完了していません。少し待ってからもう一度お試しください。'
  prepareReward()
 }
 refreshStamina()
}
window.setCourseUnlimited=value=>{
 unlimited=value===true
 refreshStamina()
}
document.addEventListener('visibilitychange',()=>{if(!document.hidden)refreshStamina()})
function openNumber(index){
 const l=courseLessons[index]
 if(!l||!playable()||!admit(index))return false
 selected=index
 switchContent(l.group)
 openLesson(l.id)
 return true
}
function pairs(values){
 const [a,b,c,d]=values
 return '<div class="studyPairs"><div><b>'+a+'</b><span>'+b+'</span></div><div><b>'+c+'</b><span>'+d+'</span></div></div>'
}
function lessonTip(section){
 const diagram=pairs(section.diagram)
 const e=section.experiment
 if(!e)return diagram
 // 教材側の experiment（title, options:[[ボタン, 表示]], selected）で同じ操作部品を使う。
 return '<div class="experiment">'+e.title+'<output aria-live="polite">'+e.options[e.selected][1]+'</output>'+
 e.options.map(([label,output],n)=>'<button type="button" data-quantity="'+n+'" data-output="'+output+'" aria-pressed="'+(n===e.selected)+'">'+label+'</button>').join('')+'</div>'
}
screen.addEventListener('click',event=>{
 const key=event.target.closest('[data-quantity]')
 if(!key)return
 const group=key.parentNode
 group.querySelectorAll('button').forEach(b=>b.setAttribute('aria-pressed',String(b===key)))
 group.querySelector('output').textContent=key.dataset.output
})
function reviews(){
 return groups().map(i=>countDone(i)===allChapters[i].lessons.length-1?button('recall-'+i,icon(record(i).reviewed?'ok':'book')+allChapters[i].title+icon('arrow'),'recall'):'').join('')
}
function clearCompanion(){
 return '<span class="clearPet" role="img" aria-label="'+companion.name+'が喜んでいます">'+
  '<span class="clearSprite"></span><span class="clearStars" aria-hidden="true">✦</span></span>'
}
function finishCourse(){
 return bar()+'<div class="lbody completion"><div class="lcelebrate">'+clearCompanion()+'<div class="llabel">'+areas[area].name+'</div><h2>全'+totalLessons+'レッスン完了</h2></div><h3>復習する</h3>'+reviews()+'</div>'+foot('areas','エリア一覧に戻る')
}
const fresh=id=>({id,correct:0,missed:0,session:null,pos:firstPosition(id),answer:-1,order:[],choiceCount:0,assisted:false,pending:[],review:false,resumeAt:null,health:companion.maxHealth,maxHealth:companion.maxHealth,hint:false,chain:0,best:0,skill:'',turns:[],reduction:0,effect:null})
const topicVersion=topic=>topic===openingTopic?1:meadowStages.includes(topic)?7:8
const start=()=>({v:topicVersion(current),page:'list',done:0,...fresh(0),reviewed:false,claimed:false,resume:{}})
const baseRound=d=>d&&Number.isInteger(d.id)&&d.id>=0&&d.id<=reviewID&&Number.isInteger(d.pos)&&sequence(d)?.[d.pos]&&Number.isInteger(d.answer)&&d.answer>=-1&&(d.answer===-1||d.answer<sequence(d)[d.pos][1].length&&power(sequence(d)[d.pos])>0)&&Array.isArray(d.order)&&d.order.length<=3&&d.order.every(i=>[0,1,2].includes(i))&&Number.isInteger(d.chain)&&d.chain>=0&&d.chain<=lessons[d.id].questions.length&&Number.isInteger(d.best)&&d.best>=d.chain&&d.best<=lessons[d.id].questions.length
const isRound=d=>baseRound(d)&&Number.isInteger(d.health)&&d.health>0&&validMaxHealth(d.maxHealth??100)&&d.health<=(d.maxHealth??100)&&
  (d.resumeAt==null||(d.review&&Number.isInteger(d.resumeAt)&&sequence(d)[d.resumeAt]))&&
  Array.isArray(d.pending)&&new Set(d.pending).size===d.pending.length&&
  d.pending.every(i=>Number.isInteger(i)&&sequence(d)[i]&&power(sequence(d)[i])>0&&(d.review||i<d.pos))&&
  (d.review===false||(d.review===true&&d.pending[0]===d.pos))
function restoreRound(d){
  if(!isRound(d))return null
  // Old wave saves carry obsolete HP. Question progress determines the single enemy's HP.
  const round={...fresh(d.id),...d,maxHealth:d.maxHealth??100,pos:Math.max(d.pos,firstPosition(d.id))}
  delete round.enemy
  if(!Array.isArray(round.turns)||round.turns.length>24||
     !round.turns.every(t=>Array.isArray(t)&&(t.length===3||t.length===4&&[0,1].includes(t[3]))&&t.every(Number.isInteger))){
    round.turns=[];round.reduction=0;round.effect=null
  }
  if(!Number.isInteger(round.reduction)||round.reduction<0||round.reduction>10)round.reduction=0
  if(!validEffect(round.effect,round.maxHealth))round.effect=null
  return round
}
// One round per section was saved in meadow v6 and later areas v7.
// Migrate every topic before computing map totals.
function migrateTopic(d,topic){
 const version=topicVersion(topic)
 if(topic===openingTopic||d?.v!==version-1)return d
 if(!Number.isInteger(d.done)||d.done<0||d.done>5)return undefined
 const done=d.done===5?2:d.done>=3?1:0
 const resume={}
 for(let old=0;old<=d.done;old++){
   const id=old===5?topic.lessons.length-1:old>=3?appliedID:0
   const lesson=topic.lessons[id]
   const part=old===5?lesson:topic.parts[old]
   const offset=lesson.steps.indexOf(part.steps[0])
   const round=d.resume?.[old]
   if(old===d.done&&old!==5){
     delete resume[id] // A completed section takes priority over its optional replay.
     if(offset)resume[id]={...fresh(id),pos:offset}
   }
   if(version===8){
     if(old===5)continue // The standalone review now has a different question.
     // Resume removed recap questions at the last question of the same section.
     if(round?.id===old&&Number.isInteger(round.pos)&&
        (old<3&&round.pos===3||old===4&&round.pos>=3&&round.pos<=6)){
       resume[id]={...fresh(id),pos:offset+part.steps.length-1}
       continue
     }
   }
   if(round?.id!==old||!Number.isInteger(round.pos)||!part.steps[round.pos]||
      !Array.isArray(round.pending)||!round.pending.every(i=>Number.isInteger(i)&&part.steps[i]))continue
   const end=offset+part.steps.length
   // An old retry may precede questions that have never been shown.
   resume[id]={...round,id,pos:round.pos+offset,pending:round.pending.map(i=>i+offset),
     resumeAt:round.review&&end<lesson.steps.length?end:null}
 }
 return {v:version,done,resume,claimed:d.claimed===true,reviewed:d.reviewed===true}
}
allChapters.forEach((topic,i)=>{
 if(progress[i])progress[i]=migrateTopic(progress[i],topic)
})
const restore=state=>{
  const d=migrateTopic(state?.privateContent,current)
  const first=start()
  if(!d||d.v!==first.v||!Number.isInteger(d.done)||d.done<0||d.done>reviewID)return first
  Object.assign(first,{done:d.done,reviewed:d.reviewed===true,claimed:d.claimed===true})
  for(let i=0;i<=d.done;i++){
    const saved=restoreRound(d.resume?.[i])
    if(saved?.id===i)first.resume[i]=saved
  }
  const activeRound=restoreRound(d)
  if(!activeRound||!['list','flow','lesson','result','treasure'].includes(d.page))return first
  return {...activeRound,v:first.v,resume:first.resume,claimed:first.claimed,reviewed:first.reviewed}
}
let s=restore({privateContent:progress[chapter]})
s.page=homeBridge?'home':'areas'
function saveLesson(){
  if(s.page==='lesson')s.resume[s.id]=Object.fromEntries(Object.keys(fresh(s.id)).map(k=>[k,s[k]]))
  save()
}
function save(){
  const copy=JSON.parse(JSON.stringify(s))
  progress[chapter]=copy
  window.webkit?.messageHandlers?.courseProgress?.postMessage(JSON.stringify({chapter,progress,stamina,area:homeArea,version:courseVersion}))
}
const meadowEnemies=[
 {name:'クラウドスライム',sprite:'meadowEnemy01'},
 {name:'花尾獣ブルーミー',sprite:'meadowEnemy02'},
 {name:'木の実兵クルミン',sprite:'meadowEnemy03'},
 {name:'橋守ヤドカリ',sprite:'meadowEnemy04'},
 {name:'ブックビートル',sprite:'meadowEnemy05'},
 {name:'いなずまハリネズミ',sprite:'meadowEnemy06'},
 {name:'芽吹きのミドロン',sprite:'meadowEnemy07'},
 {name:'風車番のゼンマイバク',sprite:'meadowEnemy08',rank:'中ボス'},
 {name:'空路のマンタ',sprite:'meadowEnemy09'},
 {name:'積み木ガメ',sprite:'meadowEnemy10'},
 {name:'時計モグラ',sprite:'meadowEnemy11'},
 {name:'調律フクロウ',sprite:'meadowEnemy12'},
 {name:'スクロールイカ',sprite:'meadowEnemy13'},
 {name:'毒傘タケゾウ',sprite:'meadowEnemy14'},
 {name:'蒼橋のグリフォン',sprite:'meadowEnemy15'},
 {name:'雲海の帆鯨ヴェント',sprite:'meadowEnemy16',rank:'ボス'}
]
// Forest artwork is numbered by the original 25 lessons. Use the spare
// characters in other areas, keeping the original lesson and save IDs.
const forestRoster=areas[1].enemies
const woodland=id=>forestRoster[id-1]
areas[1].enemies=forestRoster.filter((_,i)=>i%5===0||i%5===4)
function areaEnemies(prefix,names){
 return names.map((entry,i)=>({
   ...(typeof entry==='string'?{name:entry,sprite:prefix+'Enemy'+String(i+1).padStart(2,'0')}:entry),
   rank:i===5?'中ボス':i===9?'ボス':''
 }))
}
areas[5].enemies=areaEnemies('library',[
  'かみつき魔導書',woodland(17),'羽ペンのオクト','巻物マイマイ','ろうそくの精',
  '司書の亡霊グリモ',woodland(18),'星読みネコミア','いたずら大釜','書庫の守護獣スフィア'
])
areas[6].enemies=areaEnemies('workshop',[
  'ぜんまいネズミ',woodland(3),'バネパンチ','歯車カブト','鋼刃カマキリ',
  '鍛冶師レッカ',woodland(8),'レンチモグラ','金床ガメ','蒸気牛ボイラー'
])
areas[7].enemies=areaEnemies('town',[
  '見習いコーギー',woodland(4),'タマネギ小鬼','パンの怪物','弓使いフェレット',
  '盾隊長イノス',woodland(12),'道化コウモリ','鐘のおばけ','城門の鉄角サイ'
])
areas[8].enemies=areaEnemies('market',[
  '小判ガニ',woodland(7),'金袋の小鬼','トウガラシ鬼','行商ラクダ',
  '義賊タヌキのギン',woodland(13),'青びんの魔人','真珠の二枚貝','黄金商王ナーガ'
])
areas[9].enemies=areaEnemies('royal',[
  '白のポーン',woodland(9),'バラの妖精','角笛ガエル','宮廷魔術師チュロス',
  '白銀の鹿騎士',woodland(14),'王家の番犬','聖杯ミミック','紅翼王グリファ'
])
areas[10].enemies=areaEnemies('future',[
  '偵察ドローン',woodland(22),'電脳ウサギ','コーンロボ','電池ペンギン',
  '雷光機虎ライガ',woodland(23),'ネオントカゲ','ホログラムクラゲ','機竜ティラノス'
])
areas[11].enemies=areaEnemies('sky',[
  '雷雲ヒツジ',woodland(19),'翼の流れ星','太陽ハヤブサ','三日月ウサギ',
  '天翼騎士フクロウ',woodland(24),'ハープの精','浮遊水晶','天空神竜アステル'
])
// The opening lesson borrows a forest enemy. Without it, the hill bosses keep lessons 8 and 16.
const hillRoster=openingTopic?[woodland(2),...meadowEnemies]:meadowEnemies
// Some older sprites already turn left when they attack or take damage.
const mirrorIdle=new Set(['fortressEnemy02','fortressEnemy07','mineEnemy01','mineEnemy06','mineEnemy09'])
const mirrorAll=new Set([
 'libraryEnemy04','libraryEnemy08','workshopEnemy05','workshopEnemy10',
 'townEnemy03','townEnemy05','marketEnemy01','marketEnemy04',
 'royalEnemy03','royalEnemy05','futureEnemy03','futureEnemy10','skyEnemy04','skyEnemy05'
])
function facingClass(sprite){
 if(mirrorAll.has(sprite))return ' faceLeft'
 if(mirrorIdle.has(sprite))return ' faceLeftIdle'
 return sprite==='futureEnemy08'?' faceLeftAction':''
}
const opponent=index=>area===0?hillRoster[index]:areas[area].enemies[index]
const fighting=()=>isBattle(s.id)&&sequence(s)[s.pos][2]!=='intro'
function isRight(d=s){
  const answer=sequence(d)[d.pos][2]
  return Array.isArray(answer)?answer.every((v,i)=>d.order[i]===v):answer===d.answer
}
// Keep the current question in place while its explanation is visible.
// Only advance the queue when the learner taps Next.
function remaining(){
  const queue=s.review?s.pending.slice(1):s.pending.slice()
  if(s.answer!==-1&&!isRight())queue.push(s.pos)
  return queue
}
function hasNextScene(){
  return !s.review&&s.pos+1<sequence(s).length
}
function advance(){
  if(s.page!=='lesson'||s.health===0)return
  const forward=hasNextScene()
  s.pending=remaining()
  s.answer=-1;s.order=[];s.hint=false;s.choiceCount=0
  if(forward)s.pos++
  else if(s.pending.length){
    s.review=true
    s.pos=s.pending[0]
  }else if(s.resumeAt!=null){
    s.pos=s.resumeAt
    s.resumeAt=null
    s.review=false
  }else{
    s.review=false
    if(s.id===reviewID)s.reviewed=true
    else if(s.id===s.done)s.done++
    delete s.resume[s.id]
    s.page='result'
  }
}
function nextDamage(){
  // Native charge reductions are in tenths of the next counter.
  const reduction=s.skill===companion.skill?s.reduction:0
  return Math.round(counterDamage()*(10-reduction)/10)
}
function validEffect(effect,maxHealth=s.maxHealth){
  return effect&&['hp','incoming','recovered','prevented','survived','shield','shieldGained','reduction']
    .every(key=>Number.isInteger(effect[key])&&effect[key]>=0&&effect[key]<=maxHealth)
}
function lastDamage(){
  if(s.effect)return s.effect.incoming
  const change=s.turns.at(-1)?.[2]
  return change<=0?-change:counterDamage()
}
function recordAnswer(){
  if(!fighting())return finishAnswer(null)
  if(s.skill!==companion.skill){
    s.skill=companion.skill;s.turns=[];s.reduction=0;s.effect=null
  }
  // Store the counter before guard and shield. Swift replays the same inputs on resume.
  const change=isRight()?units(sequence(s)[s.pos]):-nextDamage()
  const {before,totalUnits}=battleHP()
  s.turns=[...s.turns,[s.health,before,change,0]]
  const bridge=window.webkit?.messageHandlers?.courseBattle
  if(!s.skill||!bridge)return finishAnswer(null)
  return resolveBattle(bridge,{skill:s.skill,maxHealth:s.maxHealth,total:totalUnits,turns:s.turns}).then(finishAnswer)
}
async function resolveBattle(bridge,request){
  busy=true
  try{return await bridge.postMessage(request)}
  catch(error){console.warn('courseBattle',error)}
  finally{busy=false}
}
function finishAnswer(result){
  if(fighting()){
    if(isRight())s.correct++
    else s.missed++
  }
  s.effect=validEffect(result)?result:null
  if(s.effect){
    s.health=s.effect.hp
    s.reduction=s.effect.reduction
  }
  if(!isRight()){
    s.assisted=true
    s.chain=0
    if(fighting()){
      if(!s.effect)s.health=Math.max(0,s.health-lastDamage())
      s.reduction=0
      if(s.health===0){
        delete s.resume[s.id]
        const admission=courseLessons[lessonIndex()]?.admission
        stamina.started=stamina.started.filter(id=>id!==admission)
        s.page='gameOver'
      }
    }
    return
  }
  if(fighting()){
    s.chain++
    s.best=Math.max(s.chain,s.best)
  }
}
const paths={menu:'M3 6h18M3 12h18M3 18h18',bulb:'M9 18h6M10 21h4M9 15C9 12 5 12 5 8a7 7 0 0 1 14 0c0 4-4 4-4 7Z',heart:'M12 21 3 12C-3 5 6 -2 12 5 18 -2 27 5 21 12Z',fire:'M10 2c2 5-5 7-5 13a7 7 0 0 0 14 0c0-3-1-5-3-7 1 3-1 4-2 4 1-4-1-8-4-10Z',next:'M9 5l7 7-7 7'}
const glyph=k=>'<svg aria-hidden="true" viewBox="0 0 24 24" fill="'+(['heart','fire'].includes(k)?'currentColor':'none')+'" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><path d="'+paths[k]+'"/></svg>'
const meter=p=>'<div class="meter"><i style="width:'+p+'%"></i></div>'
const explain=t=>'<div class="note"><span class="lime"></span><div>'+t+'</div></div>'
const motion=(node,frames,duration,options={})=>{
 if(!node||reduced.matches)return
 const a=node.animate(frames,{duration,easing:'ease-out',...options})
 a.playbackRate=prefs.speed
 return a
}
function count(n){return glyph('fire')+n+'<small>COMBO<br><em>'+'★'.repeat(n)+'☆'.repeat(lessons[s.id].questions.length-n)+'</em></small>'}
function feedbackLabel(container,cls,label){
 const el=document.createElement('div');el.className=cls;el.innerHTML=label;container.append(el);return el
}
function stars(phone,canvas,center,w,h,chain,key){
 if(reduced.matches)return
 const ctx=canvas.getContext('2d'),ratio=Math.min(2,devicePixelRatio||1)
 canvas.width=phone.clientWidth*ratio;canvas.height=phone.clientHeight*ratio;ctx.scale(ratio,ratio)
 const start=performance.now(),size=chain===2?26:14
 function frame(now){
   if(key!==epoch||!canvas.isConnected)return
   const t=(now-start)*prefs.speed/980
   ctx.clearRect(0,0,canvas.width,canvas.height)
   if(t>=1)return
   ctx.save();ctx.translate(center.x,center.y)
   const flash=Math.max(0,1-t*5.5)
   if(flash){
     const r=30+90*(1-flash),glow=ctx.createRadialGradient(0,0,0,0,0,r)
     glow.addColorStop(0,'#fff');glow.addColorStop(.4,'#fff9a0');glow.addColorStop(1,'#ffc14a00')
     ctx.fillStyle=glow;ctx.globalAlpha=flash;ctx.fillRect(-r,-r,r*2,r*2)
     ctx.strokeStyle='#fffbd5';ctx.lineWidth=3;ctx.beginPath();ctx.arc(0,0,r*.84,0,Math.PI*2);ctx.stroke()
     ctx.rotate(-.68);ctx.fillStyle='white';ctx.beginPath();ctx.moveTo(-143,0);ctx.lineTo(0,-9);ctx.lineTo(143,0);ctx.lineTo(0,9);ctx.fill()
     ctx.rotate(.68);ctx.globalAlpha=1
   }
   if(prefs.stars)for(let j=0;j<size;j++){
     const a=j*2.4,p=(t-j%4*.045)*1.18
     if(p<=0||p>=1)continue
     const d=.12+(1-Math.pow(1-p,3))*(.26+.04*(j%5)),r=(j%3?6.5:11)*Math.min(1,7*p,3*(1-p)),n=j%3?8:10
     ctx.save();ctx.translate(w*d*Math.cos(a),h*(d*Math.sin(a)+.45*p*p-.18*p));ctx.rotate(a+p*4)
     ctx.fillStyle=['#ffda57','#fff','#6cfff0','#ffc1e1'][j%4];ctx.strokeStyle='#ffffffcc';ctx.lineWidth=Math.min(1.4,r*.22);ctx.beginPath()
     for(let k=0;k<n;k++){
       const b=2*Math.PI*k/n,rr=k%2?r*.4:r
       ctx.lineTo(Math.cos(b)*rr,Math.sin(b)*rr)
     }
     ctx.closePath();ctx.fill();ctx.stroke();ctx.restore()
   }
   ctx.restore()
   requestAnimationFrame(frame)
 }
 requestAnimationFrame(frame)
}
function travel(phone,from,to,duration,blue){
 if(reduced.matches)return
 const el=feedbackLabel(phone,'orb','')
 const rect=phone.getBoundingClientRect(),a=from.getBoundingClientRect(),b=to.getBoundingClientRect()
 const x=a.left+a.width/2-rect.left-9,y=a.top+a.height/2-rect.top-9,dx=b.left+b.width/2-a.left-a.width/2,dy=b.top+b.height/2-a.top-a.height/2
 const shade=blue?'#43c7ff':'#ffbf28'
 el.style.cssText='position:absolute;pointer-events:none;z-index:3;top:'+y+'px;left:'+x+'px;width:18px;height:18px;border-radius:50%;background:white;box-shadow:0 0 0 3px '+shade+',0 0 18px 9px '+shade
 motion(el,[{transform:'scale(.25)'},{transform:'translate('+dx*.4+'px,'+dy*.5+'px)'},{transform:'translate('+dx+'px,'+dy+'px) scale(1.3)'}],duration,{easing:'ease-in',fill:'forwards'})
}
let busy=false,epoch=0
const prefs={speed:1,stars:true}
const reduced=window.matchMedia?.('(prefers-reduced-motion: reduce)')??{matches:false}
const $=selector=>screen.querySelector(selector)
const wait=ms=>new Promise(resolve=>setTimeout(resolve,ms))
const cue=name=>window.webkit?.messageHandlers?.courseHaptics?.postMessage(name)
// Skill playback belongs to the current impact, never to persisted lesson state.
let openingSkill=false
function showSkill(phase){
 const bridge=window.webkit?.messageHandlers?.courseSkill
 if(!bridge)return
 if(phase==='clear'){bridge.postMessage({phase});return}
 const foe=$('.foe'),friend=$('.friend')
 if(!foe||!friend)return
 const rect=node=>{
   const {left,top,width,height}=node.getBoundingClientRect()
   return [left,top,width,height]
 }
 bridge.postMessage({phase,enemy:rect(foe),player:rect(friend)})
}
function showOpeningSkill(){
 if(!openingSkill||s.page==='lesson'&&!fighting())return
 openingSkill=false
 if(s.page==='lesson'&&fighting()&&s.answer===-1)showSkill('opening')
}
// One level per standard six-question lesson (6 normal hits at 20 attack).
const monsterLevel=maxHP=>Math.max(1,Math.ceil(maxHP/120))
function counterDamage(){
 const level=monsterLevel(battleHP().total)
 return Math.max(1,Math.round(s.maxHealth*Math.min(20,9+level)/100))
}
function battleHP(){
 // Each required answer removes its own share once, even on a retry or after switching companions.
 const weights=sequence(s).map(units)
 const totalUnits=weights.reduce((sum,n)=>sum+n,0)
 const before=weights.reduce((sum,n,i)=>sum+(s.pending.includes(i)||(s.review?s.resumeAt!=null&&i>=s.resumeAt:i>=s.pos)?n:0),0)
 const hit=s.answer!==-1&&isRight()?weights[s.pos]:0
 return {totalUnits,before,total:totalUnits*companion.attack,hp:s.page==='result'?0:(before-hit)*companion.attack}
}
function battleStatus(){
 const shield=(s.skill===companion.skill?s.effect?.shield:null)??companion.initialShield
 return shield?'<div class="followup">シールド '+shield+'</div>':''
}
function canActivate(){
 return s.page==='lesson'&&fighting()&&s.answer===-1&&s.health>0&&s.skill===companion.skill&&
   s.effect?.ready===1&&s.turns.at(-1)?.[3]===0
}
function battlePortrait(){
 const effect=s.skill===companion.skill?s.effect:null
 if(canActivate()){
   const label=companion.name+'の追撃スキルを発動'
   return '<button type="button" class="bird ready" data-go="activate" aria-label="'+label+'"><span aria-hidden="true"><svg viewBox="0 0 12 16"><path d="M7 0 0 9h5l-1 7 8-10H7Z"/></svg>タップ</span></button>'
 }
 const gauge=effect?.gauge??(companion.hasGauge?0:null)
 const ring=Number.isInteger(gauge)&&gauge>=0&&gauge<=100?'<span class="skillGauge" style="--charge:'+gauge+'%"></span>':''
 return '<div class="bird" role="img" aria-label="'+companion.name+'">'+ring+'</div>'
}
async function activateSkill(){
 cue('attack')
 const bridge=window.webkit?.messageHandlers?.courseBattle
 if(!bridge||!canActivate())return
 // Record the tap on the previous turn. It never counts as an answer.
 const turns=s.turns.slice()
 turns[turns.length-1]=[...turns.at(-1).slice(0,3),1]
 const result=await resolveBattle(bridge,{skill:s.skill,maxHealth:s.maxHealth,total:battleHP().totalUnits,turns})
 if(!canActivate()||!validEffect(result)||result.ready!==0){
   draw(true)
   return
 }
 s.turns=turns
 s.effect=result
 s.reduction=result.reduction
 saveLesson()
 $('.bird').outerHTML=battlePortrait()
 showSkill('impact')
}
function battleMenu(){
 const row=(action,symbol,label)=>button(action,'<span>'+icon(symbol)+'</span>'+label+icon('arrow'),'menuRow')
 return '<dialog class="bmenu" aria-labelledby="battleMenuTitle">'+
   '<header><h3 id="battleMenuTitle">メニュー</h3><button type="button" data-go="resume" aria-label="バトルに戻る">'+icon('close')+'</button></header>'+
   '<div class="menuRows">'+row('again','restart','最初からやり直す')+row('list','list','レッスン選択に戻る')+'</div></dialog>'
}
function renderBattle(q,counter,pos=s.pos){
 const answered=s.page==='result'||s.answer!==-1,good=s.page==='result'||isRight(),sorting=Array.isArray(q[2])
 const {total,hp}=battleHP()
 const {questions}=lessons[s.id]
 const step=questions.indexOf(pos)+1
 const {name,sprite,rank}=opponent(lessonIndex())
 // Keep the background in motion across question and feedback redraws.
 const elapsed=performance.now()/1000
 const poses='--pan-delay:-'+elapsed%32+'s;--field:url('+areas[area].art+');--foe:url('+sprite+'.png);--hurt:url('+sprite+'Hit.png);--strike:url('+sprite+'Attack.png)'
 const level=(rank?rank+' ':'')+'Lv.'+monsterLevel(total)
 const hud='<div class="hud"><button type="button" data-go="menu" aria-label="メニュー">'+glyph('menu')+'</button><div class="enemyBar"><div class="status"><span class="level">'+level+'</span><span class="enemyName">'+name+'</span><b aria-label="残りHP '+hp+' / '+total+'">'+hp+' / '+total+'</b></div>'+meter(100*hp/total)+'</div></div>'
 const stage=hp?'<div class="stage"><div class="foe'+facingClass(sprite)+'"></div>'+battleStatus()+'</div>':'<div class="stage empty"></div>'
 const hint=button('hint',glyph('bulb')+(s.hint?'閉じる':'ヒント'),'hint',answered)
 // 問題の6番目の要素に出典（過去問の回など）があれば見出しに出す。
 const title=q[5]?q[5]:(s.review?'解き直し':lessonLabel())+'　'+lessons[s.id].title
 const card='<div class="question"><div class="meta"><span class="llabel">'+title+'</span><span class="bstep">'+counter+'</span>'+(sorting?'':hint)+'</div><div class="track">'+questions.map((_,n)=>'<i class="'+(n<step?'on':'')+'"></i>').join('')+'</div><h2 class="prompt">'+q[0]+'</h2>'+(s.hint&&!sorting?explain(hints[s.id][s.pos]):'')+'</div>'
 const status='<div class="friend">'+battlePortrait()+'<div class="health" aria-label="HP '+s.health+'">'+glyph('heart')+'<strong>'+s.health+'/'+s.maxHealth+'</strong>'+meter(100*s.health/s.maxHealth)+'</div><div class="chain '+(s.chain>=2?'hot':'')+'">'+count(s.chain)+'</div></div>'
 const grid='<div class="grid '+(sorting?'sort':'')+'">'+optionIds(q,4,pos).map(j=>{
    const rank=s.order.indexOf(j)
    return button('pick'+j,(sorting?'<b>'+(rank===-1?'–':rank+1)+'</b>':'')+q[1][j],'lanswer'+(rank>=0?' ordered':''))
 }).join('')+'</div>'+(sorting?button('grade','必殺技を出す','next',s.order.length<3):'')
 const next=hasNextScene()?(sequence(s)[pos+1]?.[2]==='intro'?guideName+'と学ぶ':'次の問題へ'):!remaining().length?(s.resumeAt!=null?'続きへ':guidedOpening?'振り返る':'クリア結果を見る'):!s.review?'間違えた問題を解く':s.pending.length===1?'もう一度解く':'次の問題へ'
 const answerText=sorting?s.order.map(i=>q[1][i]).join(' → '):q[1][s.answer]
 const yourAnswer=s.answer===-1?'':'<span>　あなたの答え '+answerText+'</span>'
 const headline=good?'正解'+yourAnswer:'<b class="bad">不正解</b>'+(sorting?'正しい順番を確認しよう':
   '正解は '+q[1][q[2]]+yourAnswer)
 const feedback='<div class="response"><div class="responseBody"><div class="result">'+headline+'</div>'+explain(q[3]+(good?'':' もう一度解いてみよう。'))+'</div>'+button('next',next+glyph('next'),'next')+'</div>'
 return '<div id="dns-motion"><div class="dns-phone '+(rank?'boss':'')+'" style="'+poses+'"><div class="scene">'+hud+stage+card+status+'<div class="answerArea">'+(answered?feedback:grid)+'</div></div></div></div>'+battleMenu()
}
function startImpact(){
 const phone=$('.dns-phone')
 if(!phone?.nodeType){draw(true);return}
 busy=true
 const key=++epoch
 const q=sequence(s)[s.pos]
 performImpact(phone,q,key).catch(error=>console.error(error)).finally(()=>{
   if(key!==epoch)return
   busy=false;draw(true)
   if(s.page==='gameOver')cue('gameOver')
   motion($('.response'),[{opacity:0},{opacity:1}],200)
 })
}
function guideOverlay(steps){
 const intro=steps[s.pos],pos=s.pos+1
 const section=lessons[s.id].sections.find(part=>part.steps.includes(intro))
 const heading='<div class="guideHead"><span>'+lessonLabel()+'　'+section.title+'</span>'+button('list',icon('back')+'レッスン選択')+'</div>'
 const sheet='<div class="guideShade"><section class="guideCard" role="dialog" aria-modal="true" aria-labelledby="guideTitle">'+heading+'<h2 id="guideTitle">'+intro[0]+'</h2>'+talk(intro[1])+lessonTip(section)+button('next',(s.pos===0?'問題を解く':section.resumeLabel??'バトルに戻る')+icon('arrow'),'lprimary')+'</section></div>'
 const background=renderBattle(steps[pos],questionCounter(pos),pos)
 return sheet+'<div inert aria-hidden="true">'+background+'</div>'
}

function finishPanel(content){
 return '<div class="guideShade"><section role="dialog" aria-modal="true" aria-labelledby="finishTitle" class="guideCard finishCard">'+content+'</section></div>'
}
function finishOverlay(content,backdrop){
 return finishPanel(content)+'<div class="finishScene" inert aria-hidden="true">'+backdrop.replaceAll('data-go=','data-inactive=')+'</div>'
}
function gameOverOverlay(){
 const q=sequence(s)[s.pos]
 const answer=Array.isArray(q[2])?q[2].map(i=>q[1][i]).join(' → '):q[1][q[2]]
 const top='<div class="finishHead">'+pet()+'<div><div class="llabel">'+lessonLabel()+'</div><h2 id="finishTitle">ゲームオーバー</h2></div></div>'
 const summary='<p>HPが0になりました。</p><p><b>正解　'+answer+'</b><br>'+q[3]+'</p>'
 const costsStamina=!unlimited&&courseLessons[lessonIndex()].admission!==null&&lessonState(lessonIndex())==='ready'
 const cost=costsStamina?'<span class="retryCost">'+bolt+'スタミナを1消費</span>':''
 const controls='<div class="finishActions">'+button('again','最初からやり直す'+cost,'lprimary retryLesson')+button('list','レッスン選択に戻る','lsecondary')+'</div>'
 return finishOverlay(top+summary+controls,lesson(false))
}
function pendingChest(){
 return playable()&&hasChest(chapter)&&s.id+1===chestAfter&&s.done===s.id+1&&!s.claimed
}
// Keep the same receipt when a saved last answer is resumed or a reply is lost.
let clearReward=null
function clearTier(){
 const rank=opponent(lessonIndex())?.rank
 return rank==='ボス'?2:rank==='中ボス'?1:0
}
function clearPanel(){
 const tier=clearTier()
 const rows=clearReward?[
  ['コイン',clearReward.coins],['ユーザー経験値',clearReward.experience],
  [companion.name+'の経験値',clearReward.otomo]
 ].filter(([,value])=>value>0).map(([label,value],i)=>
  '<div><span>'+['🪙','⭐','🐾'][i]+'　'+label+'</span><b>+'+value+'</b></div>').join(''):''
 return '<section class="courseVictory tier'+tier+'" role="status">'+
  '<div class="winStars">★ <strong>★</strong> ★</div><h2>'+['レッスンクリア','中ボス撃破','ボス撃破'][tier]+'</h2>'+
  '<div class="winPet" role="img" aria-label="'+companion.name+'"></div>'+
  '<div class="winRewards">'+rows+'</div>'+button('toMap','マップに戻る','winMap')+'</section>'
}
function animateClear(){
 const panel=$('.courseVictory')
 panel.style.setProperty('--win-art','url('+areas[area].art+')')
 if(reduced.matches)return
 const tier=clearTier()
 for(let i=0;i<=tier;i++){
  const ring=document.createElement('span')
  ring.className='winRing'
  panel.append(ring)
  motion(ring,[{scale:'.1',opacity:1},{scale:'2.4',opacity:0}],620,{delay:i*155,fill:'both'})
 }
 for(const value of panel.querySelectorAll('.winRewards b')){
  const points=Number(value.textContent)
  const start=performance.now()+550
  function countUp(now){
   if(!value.isConnected)return
   const t=Math.max(0,Math.min(1,(now-start)/650))
   value.textContent='+'+Math.round(points*(1-(1-t)**3))
   if(t<1)requestAnimationFrame(countUp)
  }
  requestAnimationFrame(countUp)
 }
 const pet=panel.querySelector('.winPet')
 motion(pet,[{transform:'scale(.2)'},{transform:'translateY(-18%) rotate('+tier*180+'deg) scale(1.1)',offset:.42},
  {transform:'translateY(0) rotate('+tier*360+'deg) scale(1,.89)',offset:.7},
  {transform:'translateY(-8%) rotate('+tier*360+'deg)',offset:.86},
  {transform:'rotate('+tier*360+'deg)'}],850+tier*150)
 for(let i=0;i<36+20*tier;i++){
  const bit=document.createElement('i')
  bit.textContent=i%6===0?'🪙':i%3===0?'✦':'▰'
  bit.style.color=['#ffdf55','#81fff6','#ffa5db','#fff'][i%4]
  panel.append(bit)
  const x=Math.round((Math.random()-.5)*panel.clientWidth*1.45)
  const y=Math.round((.15+.32*Math.random())*panel.clientHeight)
  motion(bit,[{opacity:0},{opacity:1,transform:'translate('+x*.65+'px,-'+y+'px) rotate(180deg)',offset:.38},
   {opacity:0,transform:'translate('+x+'px,45vh) rotate(540deg)'}],1300+Math.random()*800,{delay:Math.random()*300,fill:'both'})
 }
}
function showNextArea(launch){
 const index=area+1,next=areas[index]
 if(!next||!stages[index])return
 const boss=next.enemies.find(enemy=>enemy.rank==='中ボス')
 const panel=document.createElement('dialog')
 panel.className='nextArea'
 panel.setAttribute('aria-label','次のエリア '+next.name)
 panel.innerHTML='<div class="nextCard"><div class="nextScenery">'+
   '<img class="nextBoss strike'+facingClass(boss.sprite)+'" src="'+boss.sprite+'Attack.png" alt="">'+
   '<span class="nextRank"><b>中ボス</b> '+boss.name+'</span>'+
   '<small>次のエリア</small><strong>'+next.name+'</strong><span>'+next.title+'</span></div>'+
   button('area-'+index,'次のエリアへ進む'+icon('arrow'),'lprimary')+
   button('stayHere','このエリアに残る','lsecondary')+'</div>'
 panel.style.setProperty('--next-art','url('+next.art+')')
 screen.append(panel)
 launch.style.visibility='hidden'
 panel.onclose=()=>{
  launch.style.visibility=''
  panel.remove()
 }
 panel.showModal()
 motion(panel,[{translate:'0 100%'},{translate:'0 0'}],320)
 motion(panel.querySelector('.nextBoss'),[
  {opacity:0,transform:'translate(-15%,16%) scale(.24)'},
  {opacity:1,transform:'translateY(-8%) scale(1.09)',offset:.65},
  {opacity:1,transform:'none'}
 ],550,{delay:320,fill:'backwards'})
}
function returnToPath(){
 if(!$('.courseVictory')||s.page!=='result')return
 const from=lessonIndex(),last=from===totalLessons-1
 const target=pendingChest()?'gift-'+chapter:last?from:from+1
 selected=from
 s.page='list'
 draw()
 const path=screen.firstElementChild
 const disk=$('.rider').parentElement
 const launch=$('.launch')
 const finish=()=>{
  if(!path.isConnected)return
  path.inert=false
  launch.style.visibility=''
  if(last&&totalDone()===totalLessons){
   launch.querySelector('.lprimary').outerHTML=button('finish','エリアの結果を見る'+icon('arrow'),'lprimary')
   if(clearTier()===2)showNextArea(launch)
  }
 }
 if(reduced.matches){selectTile(target,false);finish();return}
 path.inert=true
 launch.style.visibility='hidden'
 const tick=document.createElement('b')
 tick.className='winTick'
 tick.textContent='✓'
 disk.append(tick)
 motion(tick,[{scale:'0'},{scale:'1.24'},{scale:'1'}],420)
 setTimeout(()=>{
  if(!path.isConnected)return
  tick.remove()
  if(target===from){finish();return}
  selectTile(target,true,720,64)
  const landing=$('.rider').parentElement
  motion(landing,[{filter:'brightness(1)'},{filter:'brightness(1.6) drop-shadow(0 0 12px #ffcf22)'},{filter:'brightness(1)'}],500,{delay:650})
  setTimeout(finish,760)
 },520)
}

function completionOverlay(l){
 if(!guidedOpening&&s.id!==reviewID)return clearPanel()
 const review=s.id===reviewID
 const status=lessonLabel()+' 完了'
 const title=review?'復習できました':current===openingTopic&&current.clearTitle?current.clearTitle:l.title
 const top='<div class="finishHead">'+clearCompanion()+'<div><div class="llabel">'+status+'</div><h2 id="finishTitle">'+title+'</h2></div></div>'
 const notes=[s.assisted?'すべての問題に正解できたね':'',isBattle(s.id)&&s.best>1?'最大'+s.best+'コンボ':''].filter(Boolean)
 const summary='<p>'+l.summary+'</p>'+(notes.length?'<div class="finishNotes">'+notes.map(n=>'<span>'+n+'</span>').join('')+'</div>':'')
 const controls=guidedOpening&&current===openingTopic&&!review
   ? '<div class="finishActions">'+button('tutorial-finish','次へ'+icon('arrow'),'lprimary')+'</div>'
   : '<div class="finishActions">'+button('list','レッスン選択に戻る'+icon('arrow'),'lprimary')+'</div>'
 const content=top+summary+controls
 if(!review)return finishPanel(content)+lessonPath()
 // Reviews have no destination on the path.
 const prior=$('.lview:not(:has(.guideShade))')
 const backdrop=prior?.querySelector?.('.response,.lfeedback')?prior.innerHTML:lesson(false)
 return finishOverlay(content,backdrop)
}
async function performImpact(phone,q,key){
 const right=q[2],hit=isRight(),sort=Array.isArray(right),{total,hp}=battleHP()
 const stage=$('.stage'),foe=$('.foe'),bird=$('.bird'),friend=$('.friend'),chain=$('.chain'),grid=$('.grid'),scene=$('.scene')
 scene.setAttribute('aria-busy','true')
 const picked=sort?$('[data-go=grade]'):$('[data-go="pick'+s.answer+'"]')
 picked.classList.add(hit?'picked':'miss')
 motion(picked,[{transform:'scale(.94)'},{transform:'scale(1.02)'},{transform:'none'}],235)
 foe.classList.add('idleOff')
 if(hit){
   bird.classList.add('launch')
   motion(bird,[{transform:'scale(.94)'},{transform:'translate(3px,-6px) scale(1.15)'},{transform:'none'}],365)
   travel(phone,bird,foe,150,false)
   await wait(150)
 }else{
   motion(foe,[{transform:'none'},{transform:'translateY(-2px) rotate(-3deg) scale(1.04,.9)',offset:.417},{transform:'translateY(16px) rotate(2deg) scale(1.14,1.12)',offset:.595},{transform:'translateY(16px) rotate(2deg) scale(1.14,1.12)',offset:.69},{transform:'translateY(-5px) scale(.98)',offset:.89},{transform:'none'}],840,{easing:'linear'})
   await wait(350);if(key!==epoch)return
   foe.classList.add('strike');travel(phone,foe,bird,150,true)
   await wait(150)
 }
 if(key!==epoch)return
 $('.orb')?.remove()
 showSkill('impact')
 const streak=s.chain
 if(!reduced.matches||hp)cue(hit?(sort?'special':'attack'):'hurt')
 chain.innerHTML=count(streak);chain.classList.toggle('hot',streak>=2)
 motion(chain,[{transform:'scale(.92)'},{transform:'scale(1.12)'},{transform:'none'}],310)
 $('.health').setAttribute('aria-label','HP '+s.health)
 $('.health strong').textContent=s.health+'/'+s.maxHealth
 $('.health i').style.width=100*s.health/s.maxHealth+'%'
 $('.followup')?.remove()
 const num=feedbackLabel(hit?stage:friend,'damageNum',hit?'−'+power(q):lastDamage()?'−'+lastDamage():'ガード')
 motion(num,[{transform:'scale(.6)',opacity:0},{transform:'scale(1.3)',opacity:1,offset:.12},{transform:'translateY(-29px)',opacity:1,offset:.76},{transform:'translateY(-40px)',opacity:0}],830,{fill:'forwards'})
 if(hit){
   const enemyHP=hp
   $('.enemyBar b').textContent=enemyHP+' / '+total
   $('.enemyBar i').style.width=enemyHP*100/total+'%'
   const rect=foe.getBoundingClientRect(),p=phone.getBoundingClientRect(),canvas=document.createElement('canvas')
   canvas.className='impactCanvas';canvas.setAttribute('aria-hidden','true');phone.append(canvas)
   stars(phone,canvas,{x:rect.x+rect.width*.5-p.x,y:rect.y+rect.height*.55-p.y},stage.clientWidth,stage.clientHeight,streak,key)
   foe.classList.add('hurt')
   motion(foe,[{filter:'brightness(1.9)',transform:'none'},{filter:'brightness(1.25)',transform:'translate(7px,-14px) rotate(6deg) scale(.91)',offset:.2},{filter:'brightness(1)',transform:'translate(-4px,0) rotate(-4deg) scale(1.02)',offset:.58},{transform:'none'}],390)
   if(streak>=2){
     const bonus=feedbackLabel(stage,'bonus',glyph('fire')+streak+' <small>COMBO</small>')
     motion(bonus,[{transform:'rotate(9deg) scale(.6)',opacity:0},{transform:'rotate(9deg) scale(1.18)',opacity:1,offset:.24},{transform:'rotate(9deg) scale(1)',opacity:1,offset:.76},{transform:'translateY(-12px) rotate(9deg)',opacity:0}],900,{delay:90,fill:'both'})
   }
   await wait(320);if(key!==epoch)return
   bird.classList.remove('launch')
   if(enemyHP)foe.classList.remove('hurt')
   else{
     const tier=clearTier()
     if(tier&&!reduced.matches){
       for(let i=0;i<tier;i++){
         const slash=document.createElement('span')
         slash.className='winSlash'
         stage.append(slash)
         const angle=i?32:-32
         motion(slash,[{transform:'rotate('+angle+'deg) scaleX(0)'},{transform:'rotate('+angle+'deg) scaleX(1)',opacity:1},
           {transform:'rotate('+angle+'deg) scaleX(1.3)',opacity:0}],280,{delay:i*130,fill:'both'})
       }
       await wait(tier*130);if(key!==epoch)return
     }
     motion(foe,[{transform:'none',opacity:1},{transform:'scale(1.04)',filter:'brightness(1.9)',opacity:.95},{transform:'scale(.5)',opacity:0}],270,{fill:'forwards'})
     await wait(220);if(key!==epoch)return
     foe.style.visibility='hidden';stage.classList.add('empty')
     cue('victory')
   }
   await wait(enemyHP?730:510)
 }else{
   if(!sort)$('[data-go="pick'+right+'"]').classList.add('picked')
   motion(friend,[0,-7,6,-5,3,0].map(x=>({transform:'translateX('+x+'px)'})),290)
   motion(bird,[{filter:'brightness(2)'},{filter:'none'}],260)
   const edge=feedbackLabel(phone,'danger','')
   edge.style.cssText='position:absolute;pointer-events:none;inset:0;box-shadow:inset 0 0 60px 10px #ff4a407d;opacity:0'
   motion(edge,[{opacity:1},{opacity:0}],430)
   await wait(125);if(key!==epoch)return
   foe.classList.remove('strike')
   await wait(875)
 }
 if(key!==epoch)return
}
function flow(){
 return '<div class="lflow">'+current.parts.slice(0,4).map((l,i)=>'<div class="lcell"><span>'+icon(['pc','server','find','book'][i])+'</span><span><small>'+l.title+'</small>'+l.summary+'</span></div>').join('')+'</div>'
}
function bar(end=''){
  return '<div class="lbar">'+button('list',icon('back')+'レッスン選択')+end+'</div>'
}
function directory(){
 const rows=areas.map((a,i)=>{
   const status=stages[i]?areaLessons[i].filter(completed).length+' / '+areaLessons[i].length+' 完了':'準備中'
   return button('area-'+i,'<span class="number">'+digits(i+1)+'</span><span class="item"><strong>'+a.title+'</strong><small>'+a.name+'　'+status+'</small></span>'+icon('arrow'),'row')
 }).join('')
 const back=homeBridge?button('home',icon('back')+'ホーム','homeBack'):''
 return '<header class="directoryHead">'+back+'<h2>エリア一覧</h2><span>'+(courseContent.exam??'')+'</span></header><nav class="catalog" aria-label="エリア一覧">'+rows+'</nav>'+extras()
}
function showAreas(){
 selected=continueAt()
 s.page='areas'
 draw()
}
window.showCourseAreas=()=>{
 if($('.staminaPanel[open]'))$('.staminaPanel').close()
 else if(s.page==='list')showAreas()
}
// Each area owns its path. The visual selection never changes saved progress.
let selected=0
function continueAt(){
 if(!playable())return 0
 const active=courseLessons.findIndex(l=>l.group===chapter&&l.id===s.done&&s.resume[l.id])
 if(active>=0)return active
 const first=firstRemaining()
 return first<0?totalLessons-1:first
}
function lessonState(i){
 if(!playable())return 'preview'
 const l=courseLessons[i]
 if(completed(l))return 'done'
 if(record(l.group)?.resume?.[l.id])return 'resume'
 // Older versions allowed starting in a later topic.
 return i===firstRemaining()||(l.id>0&&l.id===countDone(l.group))?'ready':'locked'
}
const pathBadge=state=>state==='locked'?icon('lock'):state==='done'?icon('ok'):''
// The app supplies the same order used for the native reward and animation.
const chestAt=group=>window.courseChests?.[group]??{art:'lagoon',title:'星の宝箱'}
const chestLabel=(group,number,state)=>'レッスン '+number+'の'+chestAt(group).title+'　'+(state==='locked'?'未解放':state==='done'?'開封済み':'宝箱を見る')
function chestStep(group,number){
 const {art,title}=chestAt(group)
 const state=countDone(group)<chestAfter?'locked':record(group).claimed?'done':'ready'
 const label=chestLabel(group,number,state)
 const flag=state==='ready'?'<span class="flag">'+title+icon('arrow')+'</span>':''
 return '<button type="button" class="pathStep chestStep '+state+'" data-go="gift-'+group+'" aria-label="'+label+'" '+(state==='ready'?'':'disabled')+'>'+
   '<span class="disk"><img class="bchest" alt="" src="chest-'+art+'.png">'+pathBadge(state)+'</span>'+flag+'</button>'
}
function lessonPath(){
 const a=areas[area],items=areaLessons[area]
 const count=playable()?totalDone()+' / '+items.length+' 完了':'全'+items.length+'レッスン'
 recover()
 const gauge='<span class="badgeGauge" aria-hidden="true"'+(unlimited?' hidden':'')+'>'+
   Array.from({length:capacity},(_,i)=>'<i class="'+(i<stamina.count?'full':'')+'"></i>').join('')+'</span>'
 const badge=playable()?button('stamina',bolt+gauge+'<b>'+staminaText()+'</b>','staminaBadge'):''
 const header='<header class="pathHead"><div class="pathSummary"><h2>'+a.name+'</h2><span>'+count+'</span></div>'+badge+'</header>'
 const tiles=items.flatMap((l,i)=>{
   const state=lessonState(i)
   const badge=pathBadge(state)
   const note=state==='done'?'　完了':state==='resume'?'　続きから':state==='ready'?'　ここから':''
   const enemy=opponent(i)
   if(enemy?.rank){
     const art='<span class="disk"><img class="mapBoss'+facingClass(enemy.sprite)+'" src="'+enemy.sprite+'.png" alt="'+enemy.name+'">'+badge+'</span>'
     const label='<span class="flag" aria-label="レッスン '+(i+1)+note+'　'+l.title+'　'+enemy.rank+'　'+enemy.name+'"><small>'+enemy.rank+'</small><strong>'+enemy.name+'</strong><em>レッスン '+(i+1)+'</em></span>'
     const tile=button('tile-'+i,art+label,'pathStep tile bossParty '+state)
     // Two extra rows keep the projected trail and alternating sides aligned.
     const space='<div class="pathStep bossSpace" aria-hidden="true"></div>'
     return [tile,space,space]
   }
   const titleUnits=l.title.length - (l.title.match(/[a-zA-Z0-9]/g)?.length ?? 0)*.35
   const label='<span class="flag"><small>レッスン '+(i+1)+note+'</small><span style="--title-units:'+titleUnits+'">'+l.title+'</span></span>'
   const foe=a.enemies?.[i]
   const boss=!enemy&&i===items.length-1
   const piece=foe||boss
     ? '<img class="'+(boss?'mapBoss':'mapEnemy')+facingClass(foe?.sprite)+'" src="'+(foe?foe.sprite+'.png':a.foe)+'" alt="'+(foe?.name??'ボス')+'">'+badge
     : '<span>'+(badge||i+1)+'</span>'
   const tile=button('tile-'+i,'<span class="disk">'+piece+'</span>'+label,'pathStep tile '+state)
   return playable()&&hasChest(l.group)&&l.id+1===chestAfter?[tile,chestStep(l.group,i+1)]:[tile]
 }).reverse().join('')
 const empty=items.length?'':'<span>このエリアの教材は準備中です</span>'
 const road=homeBridge?document.getElementById('hill-trail').innerHTML:''
 const scroll='<div class="pathScroll"><div class="tiles">'+tiles+'</div>'+road+'</div>'
 if(homeBridge){
   const title='<div class="mapTitle">'+button('home',icon('back'),'homeBack')+'<h2>'+a.name+'</h2></div>'
   const picker=button('areas',icon('map')+'エリア一覧'+icon('arrow'),'areaPicker')
   const top='<header class="pathHead"><div class="mapNavigation">'+title+picker+'</div>'+badge+'</header>'
   return top+'<div class="land">'+scroll+'</div><div class="launch">'+empty+'</div>'
 }
 return header+'<div class="land">'+scroll+'</div><div class="launch">'+empty+'</div>'
}
function pathFocus(node){
 return node.offsetTop+node.offsetHeight/2-(node.classList.contains('bossParty')?node.offsetHeight*.8:0)
}
// Keep the focus halfway between the trail entrance and the launch bar,
// even when the scroll layer extends into the sky for the bosses.
function pathMidpoint(scroller){
 const sky=scroller.parentElement.clientHeight*.307-scroller.offsetTop
 return (scroller.clientHeight+sky)/2-scroller.firstElementChild.offsetTop
}
// Use untransformed lesson positions so chests and boss spacers never tick.
let activeLessonY=null
function mountPathHaptics(scroller){
 let lastTick=-Infinity,centers=[]
 const midpoint=()=>scroller.scrollTop+pathMidpoint(scroller)
 function nearest(y){
   return centers.reduce((a,b)=>Math.abs(b-y)<Math.abs(a-y)?b:a)
 }
 scroller.addEventListener('touchstart',()=>{
   activeLessonY=null
   centers=Array.from(scroller.querySelectorAll('.tile'),pathFocus)
 },{passive:true})
 scroller.addEventListener('touchmove',()=>{
   if(centers.length)activeLessonY??=nearest(midpoint())
 },{passive:true})
 scroller.addEventListener('scroll',()=>{
   if(activeLessonY===null||!scroller.isConnected)return
   const y=midpoint(),next=nearest(y)
   // Ignore small reversals at the boundary between two lessons.
   if(Math.abs(next-y)+10>=Math.abs(activeLessonY-y))return
   activeLessonY=next
   const now=performance.now()
   if(now-lastTick<90)return
   lastTick=now
   cue('pathTick')
 },{passive:true})
}
// Only the ends of the path need space for the floating controls.
function centerPathTile(node,animate){
 activeLessonY=null
 if(!node)return // An area without material has no tile yet.
 const scroller=$('.pathScroll'),head=$('.pathHead'),launch=$('.launch')
 const focus=pathFocus(node)
 const card=$('.completionMap .finishCard')
 if(card){
   // Leave room for the previous step below the destination.
   const target=Math.max(head.offsetHeight+65,card.offsetTop-120)
   const top=focus+scroller.firstElementChild.offsetTop+scroller.offsetTop-target
   scroller.scrollTo({top,behavior:animate&&!reduced.matches?'smooth':'instant'})
   return
 }
 if(homeBridge){
   const top=focus-pathMidpoint(scroller)
   scroller.scrollTo({top,behavior:animate&&!reduced.matches?'smooth':'instant'})
   return
 }
 const start=head.offsetTop+head.offsetHeight,end=launch.offsetTop
 scroller.style.setProperty('--head-space',start+'px')
 scroller.style.setProperty('--launch-space',(scroller.clientHeight-end)+'px')
 const top=focus-(start+end)/2
 scroller.scrollTo({top,behavior:animate&&!reduced.matches?'smooth':'instant'})
}
function selectTile(i,animate=true,duration=260,lift=22){
 const chest=typeof i==='string'&&i.startsWith('gift-')
 const node=$('.pathStep[data-go="'+(chest?i:'tile-'+i)+'"]')
 if(!node)return
 const old=$('.pathStep[aria-pressed=true]')
 const rider=$('.rider')||document.createElement('span')
 const before=old?.querySelector('.disk').getBoundingClientRect()
 old?.setAttribute('aria-pressed','false')
 node.setAttribute('aria-pressed','true')
 selected=i
 rider.className='rider'
 node.querySelector('.disk').append(rider)
 const after=node.querySelector('.disk').getBoundingClientRect()
 if(animate&&before&&!reduced.matches){
   const dx=before.left+before.width/2-after.left-after.width/2,dy=before.top-after.top
   const jump=[{translate:dx+'px '+dy+'px'},{translate:dx/2+'px '+(dy/2-lift)+'px'},{translate:'0 0'}]
   if(lift>22){
     for(let n=1;n<=5;n++){
       const spark=document.createElement('b')
       spark.className='winSpark'
       spark.textContent='✦'
       rider.parentElement.append(spark)
       const trail=spark.animate(jump.map((frame,i)=>({...frame,opacity:[0,1,0][i]})),
         {duration,delay:n*25,easing:'ease-out',fill:'both'})
       trail.onfinish=()=>spark.remove()
     }
   }
   rider.animate(jump,{duration,easing:'ease-out'})
 }
 if($('.completionMap')){
   centerPathTile(node,animate)
   return
 }
 const action=chest?button(i,'宝箱を開ける'+icon('arrow'),'lprimary'):lessonAction(i)
 $('.launch').innerHTML=(homeBridge?button('home',icon('house'),'homeBack'): '')+action
 if(homeBridge)labelHomeButtons()
 centerPathTile(node,animate)
}
function showCompletedStep(path){
 const current=lessonIndex()
 const destination=pendingChest()?'gift-'+chapter:Math.min(current+1,totalLessons-1)
 for(const child of path.children)if(!child.matches('.guideShade'))child.inert=true
 if(reduced.matches){
   selectTile(destination,false)
   return
 }
 selectTile(current,false)
 const disk=$('.rider').parentElement
 disk.animate([{scale:'.84'},{scale:'1.18',filter:'brightness(1.6)'},{scale:'1'}],{duration:490})
 if(destination===current)return
 return setTimeout(()=>{
   selectTile(destination,true,620)
   $('.rider').parentElement.animate([{boxShadow:'0 0 0 0 #fff499'},{boxShadow:'0 0 22px 9px #ffe865'},{boxShadow:'0 0 0 0 transparent'}],{duration:850})
 },380)
}
function lessonAction(i){
 const state=lessonState(i)
 const label='レッスン '+(i+1)
 return state==='preview'?'<span>'+label+'　準備中</span>':
   state==='locked'?'<span>レッスン '+i+'の完了後に解放</span>':
   button('start-'+i,label+(state==='resume'?'を再開':state==='done'?'を復習':'を始める')+icon('arrow'),'lprimary')
}
function extras(){
 if(!playable())return ''
 const review=reviews()
 const gifts=groups().filter(hasChest).map(i=>countDone(i)>=chestAfter&&!record(i).claimed?button('gift-'+i,'レッスン '+chestNumber(i)+'の'+chestAt(i).title+icon('arrow'),'recall'):'').join('')
 return '<section class="extras"><h3>'+areas[area].name+'</h3>'+
   (totalDone()===totalLessons?button('finish','エリアの結果を見る','lprimary'):'')+
   button('flow','学習内容を確認する','recall')+gifts+(review?'<h3>復習する</h3>'+review:'')+'</section>'
}
async function showTreasure(group){
  if(busy||!['areas','list'].includes(s.page)||!hasChest(group)||!groups().includes(group)||countDone(group)<chestAfter||record(group).claimed)return
  busy=true
  try{
    save() // Send migrated progress before the native eligibility check.
    const opened=await window.webkit.messageHandlers.courseTreasure.postMessage(group)
    if(opened!==true)return
    record(group).claimed=true
    save()
    const step=$('[data-go="gift-'+group+'"]')
    if(s.page==='list'&&step){
      // Keep the trail's live perspective and scroll position.
      step.classList.replace('ready','done')
      step.disabled=true
      step.setAttribute('aria-label',chestLabel(group,chestNumber(group),'done'))
      step.querySelector('.flag')?.remove()
      step.querySelector('.disk').insertAdjacentHTML('beforeend',pathBadge('done'))
      if(selected==='gift-'+group)selectTile(continueAt())
    }else step?.remove()
  }catch(error){
    const dialog=document.createElement('dialog')
    dialog.className='staminaPanel'
    dialog.innerHTML='<form method="dialog"><p></p><button class="lsecondary">閉じる</button></form>'
    dialog.querySelector('p').textContent=String(error).includes('Sign-in required')?'ログインすると宝箱を開けられます。':'宝箱を開けませんでした。もう一度お試しください。'
    screen.append(dialog)
    dialog.addEventListener('close',()=>dialog.remove(),{once:true})
    dialog.showModal()
  }finally{
    busy=false
  }
}
// Keep stable answer IDs for scoring, review and saved sessions.
function optionIds(q,count,pos=s.pos){
 const ids=q[1].map((_,i)=>i)
 if(Array.isArray(q[2]))return ids
 const length=Math.min(count,ids.length)
 // Rotate by one slot per chapter for both three and four choices.
 const slot=(chapter*(length-1)+s.id*2+pos+Math.floor(pos/3))%length
 ids.splice(q[2],1)
 ids.splice(slot,0,q[2])
 return ids.slice(0,length)
}
function fitChoices(){
  if(s.page==="lesson"&&fighting())return
  if(s.page!=='lesson')return
  const q=sequence(s)[s.pos]
  if(!Number.isInteger(q[2])||q[1].length!==4)return
  const group=screen.querySelector('.lchoices')
  if(!group?.children)return
  const view=screen.querySelector('.lview')
  const phone=true
  const overflow=()=>phone&&view.offsetHeight>window.innerHeight
  if(s.answer===-1&&!s.hint){
    const lines=el=>Math.round(el.getBoundingClientRect().height/parseFloat(getComputedStyle(el).lineHeight))
    const title=screen.querySelector('h2')
    const dense=lines(title)>1||[...group.children].some(b=>lines(b.lastElementChild)>1)
    s.choiceCount=dense||overflow()?3:4
    if(s.choiceCount===3)group.innerHTML=choiceButtons(q,3)
  }
  // Preserve both the chosen and correct answers when the explanation needs room.
  if(s.answer!==-1&&overflow())group.classList.add('lsummary')
}
function choiceButtons(q,count){
  const sorting=Array.isArray(q[2]),answered=s.answer!==-1,good=isRight()
  return optionIds(q,count).map((i,index)=>{
    const picked=sorting?s.order.includes(i):s.answer===i
    const mark=sorting?(picked?s.order.indexOf(i)+1:'–'):String.fromCharCode(65+index)
    return button('pick'+i,'<span>'+mark+'</span><span>'+q[1][i]+'</span>','lanswer '+(picked?answered&&!good?'lwrong':'lright':answered&&q[2]===i?'lright':''),answered)
  }).join('')
}
function lesson(impact){
  const l=lessons[s.id],steps=sequence(s),q=steps[s.pos],intro=q[2]==='intro',sorting=Array.isArray(q[2])
  const answered=s.answer!==-1
  const battle=fighting()
  if(intro)return guideOverlay(steps)
  const counter=s.review?'残り'+(answered?remaining().length:s.pending.length)+'問':questionCounter(s.pos)
  if(battle)return renderBattle(q,counter)
  const header=s.review?bar('<b>'+counter+'</b>'):bar('<div class="lpips">'+steps.map((v,i)=>'<span class="'+(i<=s.pos?'lfilled':'')+'"></span>').join('')+'</div><b>'+counter+'</b>')
  let main=header+'<div class="lbody '+(battle?'bquiz':'')+'"><div><div class="llabel">'+(battle?'<span class="bstep">'+counter+'</span>':'')+(s.review?'解き直し　':lessonLabel()+'　')+l.title+'</div><h2>'+q[0]+'</h2></div>'
  const good=isRight()
  const count=(answered||s.hint)&&s.choiceCount===3&&(!answered||optionIds(q,3).includes(s.answer))?3:4
  main+='<div class="lchoices">'+choiceButtons(q,count)+'</div>'
  if(answered){
    const attack=(sorting?'必殺技':companion.name+'の攻撃')+'で'+power(q)+'ダメージ'
    const taken=companion.name+'が'+lastDamage()+'ダメージを受けた'
    const info=good?(battle?'正解　'+attack:'正解'):battle?taken:guideName+'の解説'
    const note=!good&&hasNextScene()?'最後にもう一度解いてみよう。':''
    main+='<div class="lfeedback '+(good?'':'lwrong btip')+'">'+(good?'':pet())+'<div><b>'+info+'</b>'+q[3]+(note?'<div>'+note+'</div>':'')+'</div></div>'
    const label=hasNextScene()?'次へ':
      !remaining().length?(s.resumeAt!=null?'続きへ':guidedOpening?'振り返る':'クリア結果を見る'):!s.review?'間違えた問題を解く':s.pending.length===1?'もう一度解く':'次の問題へ'
    return main+'</div>'+foot('next',label)
  }
  if(sorting)return main+'<div class="lquiet">選んだ順に番号がつきます。もう一度タップすると選び直せます。</div></div>'+foot('grade','必殺技を出す','',s.order.length<3)
  return main+'<p class="lquiet">答えをひとつ選んでください</p></div><div class="lfoot">'+(s.hint?'<div class="lfeedback"><b>ヒント</b>'+hints[s.id][s.pos]+'</div>':button('hint','ヒントを見る','lsecondary'))+'</div>'
}
// Keep the map (including its native backdrop) in place until the ripple covers it.
let entrance=null
function enterBattle(path,view){
  const layer=document.createElement('div')
  layer.className='lessonEntrance'
  layer.setAttribute('aria-hidden','true')
  const add=cls=>feedbackLabel(layer,cls,'')
  const water=add('water')
  const rings=[add('ring'),add('ring main'),add('ring echo')]
  const sparks=Array.from({length:12},()=>add('glint'))
  const landing=add('landing'),token=add('token')
  screen.append(layer)
  screen.classList.add('entering')
  view.classList.add('arrival')
  screen.inert=true
  const bounds=screen.getBoundingClientRect()
  const fromHome=path.classList.contains('homeScene')
  let revealPending=fromHome&&guidedOpening
  function revealTutorial(){
    if(!revealPending)return
    revealPending=false
    homeBridge.postMessage('tutorialReveal')
  }
  const rider=fromHome?homePoint():path.querySelector('.rider').getBoundingClientRect()
  const pet=view.querySelector('.friend .bird')
  // The launch button remains available even after the selected tile scrolls away.
  const launch=path.querySelector('.launch')
  const visible=fromHome||(rider.bottom>path.querySelector('.pathScroll').getBoundingClientRect().top&&
    rider.bottom>path.querySelector('.pathHead').getBoundingClientRect().bottom&&rider.top<launch.getBoundingClientRect().top)
  const origin=visible?rider:launch.querySelector('.lprimary').getBoundingClientRect()
  const x=origin.left+origin.width/2-bounds.left,y=origin.top+origin.height/2-bounds.top
  const lift=Math.min(58,y*.16)
  // Hiding the native bars expands WebKit during the jump. Keep the launch
  // point and clock, but aim at the companion in the expanded battle.
  let dx,dy,radius,offset
  function resize(){
    const box=screen.getBoundingClientRect()
    const bird=pet.getBoundingClientRect()
    dx=bird.left+bird.width/2-box.left-x
    dy=bird.top+bird.height/2-box.top-y
    const farCorner=Math.hypot(Math.max(x,box.width-x),Math.max(y-lift,box.height-y+lift))
    radius=Math.max(farCorner+36,box.height*.86)
    offset=view.getBoundingClientRect().left-box.left
    landing.style.left=x+dx+'px'
    landing.style.top=y+dy+'px'
  }
  const move=(a,b)=>'translate3d('+a+'px,'+b+'px,0)'
  const phase=(t,a,b)=>Math.min(1,Math.max(0,(t-a)/(b-a)))
  const smooth=t=>t*t*(3-2*t)
  const out=t=>1-(1-t)**3
  const pulse=t=>Math.sin(Math.PI*t)
  const arc=t=>dy*t-380*t*(1-t)
  const circle=(r,a,b)=>'circle('+r+'px at '+a+'px '+b+'px)'
  path.style.transformOrigin=x+'px '+y+'px'
  resize()
  let frame,started
  const finish=()=>{
    cancelAnimationFrame(frame)
    clearTimeout(fallback)
    path.remove()
    layer.remove()
    view.style.removeProperty('clip-path')
    view.classList.remove('arrival')
    view.style.removeProperty('--veil')
    view.style.removeProperty('--arrivingPet')
    screen.classList.remove('entering')
    if(homeBridge)document.documentElement.classList.remove('onHills')
    screen.inert=false
    entrance=null
    revealTutorial() // Also covers suspended animation frames.
    updateBackdrop(false)
    showOpeningSkill()
  }
  function paint(now){
    started??=now
    const t=Math.min(1,(now-started)/560)
    if(t===1||reduced.matches)return finish()
    if(t>0)revealTutorial()
    const v=phase(t,.14,.84),pop=out(phase(t,0,.19))
    const cy=y-lift*smooth(phase(t,.15,.7))
    const r=38*pop+(radius-38)*smooth(phase(t,.15,.99))
    const lead=48*out(phase(t,0,.165))+(radius-40)*smooth(phase(t,.078,.914))
    const tail=32*out(phase(t,.082,.24))+(radius-33)*smooth(phase(t,.22,1))
    const outer=r+.7*(lead-r)
    path.style.transform='scale('+(1+.095*smooth(phase(t,.06,.84)))+')'
    view.style.clipPath=circle(r,x-offset,cy)
    view.style.setProperty('--veil',1-smooth(phase(t,.21,.48)))
    if(t>=.84)view.style.setProperty('--arrivingPet','var(--pet)')
    water.style.clipPath=circle(outer,x,cy)
    rings.forEach((ring,i)=>{
      const size=[outer,r,r+.7*(tail-r)][i]
      ring.style.transform=move(x,cy)+' scale('+size/128+')'
      ring.style.borderWidth=[1.68,3.64,1.47][i]*128/Math.max(size,36)+'px'
      ring.style.opacity=[.85,1,.67][i]*smooth(phase(size,4,44))*(1-smooth(phase(t,.76,.99)))
    })
    const scale=fromHome?1+(rider.width/49-1)*(1-smooth(phase(t,0,.55))):
      .78+.22*pop+1.6*v*(1-v)+.23*pulse(phase(t,0,.26))+.1*pulse(phase(t,.84,1))
    token.style.transform=move(x+dx*smooth(v),y+arc(v))+' rotate('+(-14*Math.sin(2*Math.PI*v))+'deg) scale('+scale+')'
    token.style.opacity=(fromHome?1:smooth(phase(t,0,.085)))*(1-smooth(phase(t,.88,1)))
    const land=phase(t,.795,1)
    landing.style.transform='scale('+(.94+.95*out(land))+')'
    landing.style.opacity=pulse(land)*(1-land*.56)
    sparks.forEach((spark,i)=>{
      const p=i/14,z=phase(t,.13+.67*p,.44+.59*p)
      const a=x+dx*smooth(p)+(i%2?1:-1)*z*26,b=y+arc(p)+z*34
      spark.style.transform=move(a,b)+' rotate('+z*56+'deg) scale('+pulse(z)*(.45+i%3*.27)+')'
      spark.style.opacity=pulse(z)
    })
    frame=requestAnimationFrame(paint)
  }
  // A backgrounded WebView may suspend animation frames.
  const fallback=setTimeout(finish,850)
  entrance={finish,resize}
  paint(performance.now())
}
document.addEventListener('hillArtworkChanged',event=>{
  if(s.page==='list'||(s.page==='result'&&s.id!==reviewID))updateBackdrop(true,event.detail)
})
function updateBackdrop(onPath,art=onPath?areas[area].art:null){
  if(homeBridge)return
  const backdrop=window.webkit?.messageHandlers?.coursePath
  const page=document.documentElement
  if(backdrop&&(onPath||page.classList.contains('nativePath'))){
    page.classList.toggle('nativePath',onPath)
    backdrop.postMessage(onPath?{art,title:areas[area].title}:null)
  }
}
// Only the visible phase and the fixed curriculum number go to the native
// screen monitor. Keep courseProgress, answers and player data separate.
function courseScreenKey(){
  if(s.page==='result'&&s.id===reviewID)return 'basicsReviewClear'
  if(s.page==='lesson'&&s.id===reviewID)return s.answer===-1?'basicsReview':'basicsReviewAnswer'
  const pages={areas:'basicsAreas',list:'basicsPath',flow:'basicsFlow',finish:'basicsFinish'}
  if(pages[s.page])return pages[s.page]
  const number=lessonIndex()+1
  if(number<1||number>totalLessons)return null
  const phase=s.page==='result'?'Clear':s.page==='gameOver'?'GameOver':
    sequence(s)[s.pos][2]==='intro'?'Guide':s.answer!==-1?'Explanation':
    s.review?'Retry':opponent(number-1).rank?'Boss':'Question'
  return 'basics'+phase+':'+number
}
let lastCourseScreen
function reportCourseScreen(key=courseScreenKey()){
  if(!key||key===lastCourseScreen)return
  lastCourseScreen=key
  window.webkit?.messageHandlers?.courseScreen?.postMessage(key)
}
function reportDialog(dialog,key){
  reportCourseScreen(key)
  dialog.addEventListener('close',()=>{
    if(lastCourseScreen===key)reportCourseScreen()
  },{once:true})
}
// The native home is a second entrance to this same lesson session.
let homeExpanded=false, homeOrigin=[], detachTrail=null
function publishHome(){
  recover()
  selected=continueAt()
  homeExpanded=false
  sendHome(selected,false)
  scheduleRefill()
}
function sendHome(index,returning){
  const items=areaLessons[area], item=items[index]
  homeBridge.postMessage(JSON.stringify({
    area:areas[area].name,done:playable()?totalDone():0,count:items.length,
    returning,number:index+1,title:item.title,state:lessonState(index),
    next:items[index+1]?.title,stamina:staminaText(),
    staminaCount:unlimited?null:stamina.count,staminaCapacity:capacity
  }))
}
function labelHomeButtons(){
  screen.querySelectorAll('.homeBack').forEach(b=>b.setAttribute('aria-label','ホームに戻る'))
}
function homePoint(){
  const box=screen.getBoundingClientRect()
  const [x,y,w]=homeOrigin
  const size=w||box.width*.46
  return new DOMRect((x||box.width*.395)-size/2,(y||box.height*.29)-size/2,size,size)
}
function returnHome(){
  s.page='home'
  draw()
}
if(homeBridge){
  document.documentElement.classList.add('homeCourse')
  // The native tab bar changes the viewport height. Crop the scenery below it
  // instead of rescaling it along with the controls.
  let sceneryWidth=0,sceneryHeight=0
  function sizeScenery(){
    const {innerWidth,innerHeight}=window
    if(innerWidth!==sceneryWidth){
      sceneryWidth=innerWidth
      sceneryHeight=innerWidth===window.screen.width?window.screen.height:0
    }
    sceneryHeight=Math.max(sceneryHeight,innerHeight)
    document.body.style.setProperty('--scenery-height',sceneryHeight+'px')
  }
  sizeScenery()
  window.addEventListener('resize',sizeScenery)
  window.openFromHome=(action,origin)=>{
    if(s.page!=='home'||busy||entrance)return
    homeOrigin=origin
    if(action==='tutorial'){
      selectArea(0)
      homeArea=0
      guidedOpening=true
      if(openNumber(0)){
        saveLesson()
        draw()
        if(!entrance)homeBridge.postMessage('tutorialReveal')
      }
      return
    }
    if(action==='areas'||(action==='start'&&!playable()))return showAreas()
    selected=continueAt()
    if(action==='start'){
      recover()
      if(courseLessons[selected].admission!==null&&!unlimited&&!stamina.count&&!stamina.started.includes(courseLessons[selected].admission)&&lessonState(selected)==='ready'){
        action='stamina'
      }else{
        if(!openNumber(selected))return
        saveLesson()
        draw()
        return
      }
    }
    if(action==='next'&&areaLessons[area][selected+1])selected++
    s.page='list'
    draw()
    if(action==='stamina')showStamina()
    else flyMap(false)
  }
}

// All keyframes share one clock so the trip home retraces the same arc.
function flyMap(back,departure=null){
  if(reduced.matches){if(back)returnHome();return}
  const layer=$('.land'),pet=$('.rider')
  const effects=document.createElement('div')
  effects.className='mapFlight'
  effects.setAttribute('aria-hidden','true')
  screen.append(effects)
  const hero=document.createElement('i')
  effects.append(hero)
  const origin=departure?.rect??homePoint()
  const duration=departure?940:720
  const moving=[]
  const animate=(el,frames,time,delay=0)=>{
    const animation=el.animate(frames,{duration:time,delay:back?duration-time-delay:delay,
      direction:back?'reverse':'normal',easing:'ease-in-out',fill:'both'})
    moving.push(animation)
  }
  screen.inert=true
  pet.style.visibility='hidden'
  if(departure){
    const scenery=document.createElement('div')
    scenery.className='departingMap'
    scenery.style.backgroundImage='url('+departure.art+')'
    effects.prepend(scenery)
    animate(scenery,[{opacity:1,transform:'scale(1)'},{opacity:0,transform:'translateY(12%) scale(1.28)'}],520)
    animate(layer,[{opacity:0,transform:'translateY(-12%)'},{opacity:1,transform:'none'}],520,300)
  }else animate(layer,[{opacity:0},{opacity:1}],410,110)
  animate($('.pathHead'),[{opacity:0,transform:'translateY(-30px)'},{opacity:1,transform:'none'}],340,departure?440:270)
  animate($('.launch'),[{opacity:0,transform:'translateY(60px)'},{opacity:1,transform:'none'}],320,departure?540:340)
  const sparks=Array.from({length:18},()=>effects.appendChild(document.createElement('span')))
  let start,frame,landing
  function paint(now){
    start??=now
    const elapsed=Math.min(1,(now-start)/duration)
    const remaining=1-elapsed
    const reveal=240/duration
    if(landing){
      if(elapsed===1||reduced.matches)finish()
      else frame=requestAnimationFrame(paint)
      return
    }
    const t=back?remaining:elapsed
    const board=screen.getBoundingClientRect()
    const dest=pet.getBoundingClientRect()
    const targetY=departure?dest.top+dest.height/2:Math.max(layer.querySelector('.pathScroll').getBoundingClientRect().top+14,
      Math.min(dest.top+dest.height/2,$('.launch').getBoundingClientRect().top-35))
    const x=origin.left+origin.width/2-board.left,y=origin.top+origin.height/2-board.top
    const dx=dest.left+dest.width/2-board.left-x
    const dy=targetY-board.top-y
    const lift=departure?Math.max(0,Math.min(165,Math.min(y,y+dy)-62)):97
    function point(p){
      const v=p*p*(3-2*p)
      return 'translate3d('+(x+dx*v+32*Math.sin(Math.PI*p))+'px,'+(y+dy*v-lift*Math.sin(Math.PI*p))+'px,0)'
    }
    const pose=p=>point(p)+' rotate('+(-12*Math.sin(p*Math.PI*2))+'deg) scale('+((origin.width*(1-p)+dest.width*p)/100)+')'
    hero.style.transform=pose(t)
    sparks.forEach((spark,i)=>{
      const p=(i+1)/20,q=Math.max(0,1-Math.abs(t-p)*3.8)
      spark.style.transform=point(p)+' translate('+(i%2?1:-1)*(15+i%5*9)+'px,'+(q*18)+'px) scale('+q+')'
      spark.style.opacity=q
    })
    if(back&&remaining<=reveal&&elapsed<1&&!reduced.matches){
      // Keep moving while SwiftUI restores the tab bar and resizes the map.
      // Match the incoming speed, then settle before the native artwork takes over.
      const frames=Array.from({length:16},(_,i)=>{
        const u=Math.max(0,1-i/12)
        return {transform:pose(t*u*u*(2.2-1.2*u))}
      })
      const options={duration:remaining*duration,fill:'both'}
      landing=hero.animate(frames,options)
      moving.push(landing,hero.animate([{filter:getComputedStyle(hero).filter},{filter:'none'}],options))
      for(const spark of sparks){
        if(+spark.style.opacity>0) moving.push(spark.animate([{opacity:spark.style.opacity},{opacity:0}],options))
      }
      sendHome(continueAt(),true)
    }
    if(elapsed===1||reduced.matches)finish()
    else frame=requestAnimationFrame(paint)
  }
  function finish(){
    cancelAnimationFrame(frame)
    clearTimeout(timeout)
    moving.forEach(a=>a.cancel())
    effects.remove()
    pet.style.visibility=''
    screen.inert=false
    busy=false
    if(back)returnHome()
  }
  busy=true
  const timeout=setTimeout(finish,duration+280)
  paint(performance.now())
}

function fitBattlePrompt(view){
  const prompt=view.querySelector('#dns-motion .prompt')
  if(!prompt)return
  prompt.style.fontSize=''
  prompt.style.whiteSpace='nowrap'
  const width=prompt.clientWidth, needed=prompt.scrollWidth
  if(width && needed>width){
    const size=parseFloat(getComputedStyle(prompt).fontSize)*(width-1)/needed
    if(size>=14)prompt.style.fontSize=size+'px'
  }
  prompt.style.whiteSpace=''
}

function mountAreaWeather(container){
  mountWindmillWeather(container,areas[area].seasonal)
}

window.setCourseScenery=preview=>{
  window.courseScenery=preview
  refreshWindmillWeather()
}

function mountBattle(view){
  fitBattlePrompt(view)
  const scene=view.querySelector('#dns-motion .scene')
  if(scene)mountWindmillWeather(scene,areas[area].seasonal)
}

let fullscreen=false
function draw(impact=false){
  entrance?.finish()
  detachTrail?.()
  detachTrail=null
  const completionMap=guidedOpening&&s.page==='result'&&s.id!==reviewID
  const onPath=s.page==='list'||completionMap
  const jumping=s.page==='lesson'&&isBattle(s.id)&&!reduced.matches&&$('.land .rider,.homeScene')
  if(homeBridge){
    const terrain=onPath||s.page==='home'||!!jumping
    document.documentElement.classList.toggle('onHills',terrain)
    if(terrain)document.body.style.setProperty('--hills','url('+areas[area].art+')')
    if(s.page==='home'){
      screen.innerHTML='<div class="lview homeScene" aria-hidden="true"></div>'
      mountAreaWeather(screen.firstElementChild)
      publishHome()
      return
    }
    if(!homeExpanded){
      homeExpanded=true
      homeBridge.postMessage('expanded')
    }
  }
  const battle=isBattle(s.id)&&['lesson','result','gameOver'].includes(s.page)
  if(fullscreen!==battle){
    fullscreen=battle
    window.webkit?.messageHandlers?.courseFullscreen?.postMessage(battle)
  }
  const l=lessons[s.id]
  let html=''
  if(s.page==='areas')html=directory()
  if(s.page==='list')html=lessonPath()
  if(s.page==='finish')html=finishCourse();
  if(s.page==='flow')html=bar()+'<div class="lbody"><h2>'+current.title+'</h2>'+flow()+talk(current.parts[4]?.summary??current.lessons[0].summary)+'</div>'+foot('list','レッスン選択に戻る');
  if(s.page==='lesson')html=lesson(impact)
  if(s.page==='result')html=completionOverlay(l)
  if(s.page==='gameOver')html=gameOverOverlay()
  reportCourseScreen()
  if(!impact)window.scrollTo(0,0)
  const content='<div class="lview'+(completionMap?' completionMap':'')+'">'+html+'</div>'
  if(jumping){
    const path=screen.firstElementChild
    screen.insertAdjacentHTML('beforeend',content)
    mountBattle(screen.lastElementChild)
    enterBattle(path,screen.lastElementChild)
    return
  }
  screen.innerHTML=content
  mountBattle(screen)
  updateBackdrop(onPath)
  if(homeBridge)labelHomeButtons()
  if(s.page!=='lesson')showSkill('clear')
  if(onPath){
    if(!window.webkit?.messageHandlers?.coursePath)screen.firstElementChild.style.setProperty('--terrain','url('+areas[area].art+')')
    mountAreaWeather($(".land"))
    const path=screen.firstElementChild
    const move=completionMap?showCompletedStep(path):null
    if(!completionMap)selectTile(selected,false)
    if(homeBridge&&!completionMap)mountPathHaptics($('.pathScroll'))
    const trail=homeBridge?mountHillTrail($('.land')):null
    // WebKit resizes after SwiftUI shows or hides the navigation and tab bars.
    const layout=new ResizeObserver(()=>{
      if(path.isConnected&&!entrance){
        centerPathTile(path.querySelector('.pathStep[aria-pressed=true]'),false)
        trail?.paint()
      }
    })
    detachTrail=()=>{clearTimeout(move);layout.disconnect();trail?.dispose()}
    layout.observe(path)
    layout.observe($('.pathHead'))
    layout.observe($(completionMap?'.finishCard':'.launch'))
    if(playable()){
      $('.staminaBadge').setAttribute('aria-label','スタミナ '+staminaText())
      scheduleRefill()
    }
  }
  if($('.courseVictory')){
    animateClear()
    const timer=setTimeout(returnToPath,reduced.matches?2200:2700+clearTier()*300)
    detachTrail=()=>clearTimeout(timer)
  }
  fitChoices()
  showOpeningSkill()
}
function openLesson(i){
  const previous=s.resume[i]
  Object.assign(s,fresh(i))
  if(i>s.done){s.page='list';return}
  const resuming=isRound(previous)&&previous.id===i
  if(resuming)for(const k of Object.keys(fresh(i)))s[k]=previous[k]
  if(isBattle(i)&&!guidedOpening&&!s.session&&window.webkit?.messageHandlers?.courseClear){
    const bytes=crypto.getRandomValues(new Uint8Array(16))
    bytes[6]=(bytes[6]&15)|64
    bytes[8]=(bytes[8]&63)|128
    s.session=Array.from(bytes,(byte,i)=>([4,6,8,10].includes(i)?'-':'')+byte.toString(16).padStart(2,'0')).join('')
  }
  clearReward=null
  openingSkill=isBattle(i)&&!resuming
  s.page='lesson'
}
let lastWidth=0,lastHeight=0
function resizeChoices(){
  if(busy)return
  const width=root.clientWidth,height=window.innerHeight
  if(width===lastWidth&&height===lastHeight)return
  lastWidth=width;lastHeight=height
  if(s.page==='lesson'&&fighting())fitBattlePrompt(screen)
  if(entrance){entrance.resize();return}
  if(s.page==='lesson'&&fighting())return
  if(s.page==='lesson'&&s.answer===-1&&!s.hint&&sequence(s)[s.pos][1].length===4)draw()
}
if(typeof ResizeObserver!=='undefined')new ResizeObserver(resizeChoices).observe(root)
window.addEventListener('resize',resizeChoices)
root.addEventListener('click',async e=>{
  // The header and rows cover the card. Backdrop taps target the dialog itself.
  if(e.target.matches('.bmenu[open]')){e.target.close();return}
  const el=e.target.closest('button')
  if(!el||el.disabled||busy||entrance)return
  const a=el.dataset.go
  // A second tap on the selected tile delegates to the start button.
  if(a==='tile-'+selected&&$('.launch .lprimary'))return $('.launch .lprimary').click()
  // Graded answers and skill activation already have their own feedback.
  const graded=a==='grade'||(a?.startsWith('pick')&&!Array.isArray(sequence(s)[s.pos][2]))
  if(!graded&&a!=='activate')cue('tap')
  if(!a)return
  if(homeBridge&&guidedOpening&&(a==='list'||a==='tutorial-finish')){
    const completed=a==='tutorial-finish'&&s.page==='result'&&current===openingTopic
    guidedOpening=false
    returnHome()
    if(completed)homeBridge.postMessage('tutorialFinished')
    return
  }
  if(homeBridge&&a==='home'){
    if(s.page==='list')flyMap(true)
    else returnHome()
    return
  }
  if(a.startsWith('tile-')){
    selectTile(Number(a.slice(5)))
    return
  }
  if(a==='toMap')return returnToPath()
  if(a==='stayHere')return el.closest('dialog').close()
  if(a==='stamina')return showStamina()
  if(a==='closeStamina')return $('.staminaPanel').close()
  if(a==='watch')return watchReward()
  if(a==='activate')return activateSkill()
  if(a==='menu'){
    showSkill('clear')
    const menu=$('.bmenu')
    menu.showModal()
    reportDialog(menu,'basicsMenu')
    motion(menu,[{opacity:0,transform:'scale(.9)'},{opacity:1,transform:'scale(1)'}],200)
    return
  }
  if(a==='resume'){screen.querySelector('.bmenu').close();return}
  let impact=false
  if(a==='areas'){showAreas();return}
  else if(a==='again'){
    if(s.page==='gameOver'&&!admit(lessonIndex()))return
    $('.bmenu[open]')?.close()
    delete s.resume[s.id]
    openLesson(s.id)
  }
  else if(a.startsWith('area-')){
    const departure=el.closest('.nextArea')&&!reduced.matches
      ? {rect:$('.rider').getBoundingClientRect(),art:areas[area].art}:null
    selectArea(Number(a.slice(5)))
    homeArea=area
    if(playable()&&!groups().includes(chapter)){
      const next=firstRemaining()
      switchContent(courseLessons[next<0?totalLessons-1:next].group)
    }
    save()
    selected=continueAt()
    s.page='list'
    draw()
    if(departure&&$('.rider'))flyMap(false,departure)
    return
  }else if(a==='list'){
    $('.bmenu[open]')?.close()
    if(s.page==='result'&&s.id!==reviewID)selected=pendingChest()?'gift-'+chapter:continueAt()
    else if(s.page==='lesson'||s.page==='gameOver')selected=s.id===reviewID?continueAt():lessonIndex()
    s.page='list'
  }else if(a==='flow'||a==='finish')s.page=a
  else if(a.startsWith('gift-'))return showTreasure(Number(a.slice(5)))
  else if(a.startsWith('recall-')){switchContent(Number(a.slice(7)));openLesson(reviewID)}
  else if(a.startsWith('start-')){
    if(!openNumber(Number(a.slice(6))))return
  }
  else if(a.startsWith('pick')){
    if(s.answer!==-1)return
    const i=Number(a.slice(4)),right=sequence(s)[s.pos][2]
    if(Array.isArray(right)){
      if(s.order.includes(i))s.order=s.order.filter(x=>x!==i)
      else s.order.push(i)
    }else{s.answer=i;impact=true}
  }else if(a==='grade'){
    if(s.order.length!==3||s.answer!==-1)return
    s.answer=0
    impact=true
  }else if(a==='hint'){
    s.assisted=true;s.hint=!s.hint
  }else if(a==='next'){
    if(s.page!=='lesson'||(s.answer===-1&&sequence(s)[s.pos][2]!=='intro'))return
    const bridge=window.webkit?.messageHandlers?.courseClear
    const previous=bridge&&!guidedOpening&&s.id!==reviewID?{...s}:null
    advance()
    if(previous&&s.page==='result'){
      busy=true
      try{
        clearReward=await bridge.postMessage({session:s.session,tier:clearTier(),correct:s.correct,missed:s.missed})
      }catch(error){
        s=previous
        saveLesson()
        el.textContent='報酬の保存を再試行'
        return
      }finally{busy=false}
      delete s.session
    }
  }
  if(impact){
    const pending=recordAnswer()
    if(pending)await pending
  }
  saveLesson()
  if(impact&&fighting()){
    cue(isRight()?'battleCorrect':'battleMiss')
    startImpact()
    return
  }
  draw(impact)
  if(impact)cue(isRight()?'correct':'miss')
})
window.setCourseCompanion=value=>{
 companion=courseCompanion(value)
 // An impact redraws itself when it ends. Keep the current question and its choices.
 if(!busy&&!['home','areas','list','result'].includes(s.page)){
  const menuOpen=!!$('.bmenu[open]')
  draw(true)
  if(menuOpen&&$('.bmenu')){const menu=$('.bmenu');menu.showModal();reportDialog(menu,'basicsMenu')}
 }
}
draw()
})()
