// 簿記版「基礎から学ぶ」のビルド不要チェック（IT版 Scripts/test-basics-course.mjs と同じ方式）。
// Run from the repository root: node boki/Scripts/test-boki-basics-course.mjs
import { strict as assert } from 'node:assert'
import { execFileSync } from 'node:child_process'
import { mkdtempSync, cpSync, readFileSync, writeFileSync, rmSync } from 'node:fs'
import { tmpdir } from 'node:os'
import { join, dirname } from 'node:path'
import { pathToFileURL, fileURLToPath } from 'node:url'

const here = dirname(fileURLToPath(import.meta.url))
const bundle = process.argv[2] || join(here, '..', 'Quiz', 'BokiBasics.bundle')
const temp = mkdtempSync(join(tmpdir(), 'boki-basics-'))
try {
    const dir = join(temp, 'course')
    cpSync(bundle, dir, { recursive: true })
    const js = join(dir, 'course.js')
    const original = readFileSync(js, 'utf8')
    const test = readFileSync(join(here, 'BokiBasicsCourseTest.js'), 'utf8')
    // Native bridge stand-ins: progress capture and an accepted treasure. No courseClear: development
    // builds must not grant lesson rewards.
    const bridge = 'window.webkit={messageHandlers:{courseProgress:{postMessage(v){window.lastProgress=v}},' +
        'courseTreasure:{postMessage(){return Promise.resolve(true)}}}};\n'
    // Skip visual delays so every lesson and retry transition runs synchronously.
    const source = bridge + original.replace('function startImpact(){', 'function startImpact(){draw(true);return;')
        .replace(/\}\)\(\)\s*$/, () => test + '\n})()')
    assert(source.includes(test))
    writeFileSync(js, source)
    let chapters
    for (const width of [390, 1150]) {
        const result = execFileSync('/Applications/Google Chrome.app/Contents/MacOS/Google Chrome', [
            '--headless', '--force-prefers-reduced-motion', '--disable-extensions', '--no-first-run', '--no-default-browser-check',
            '--disable-background-networking', '--disable-sync', '--user-data-dir=' + join(temp, 'chrome'),
            '--hide-scrollbars', '--window-size=' + width + ',844', '--virtual-time-budget=8000', '--dump-dom',
            pathToFileURL(join(dir, 'index.html')).href
        ], { encoding: 'utf8', stdio: ['ignore', 'pipe', 'ignore'], timeout: 90000, maxBuffer: 8000000 })
        const line = (result.match(/<pre id="testResult">([\s\S]*?)<\/pre>/) || [])[1] || result.slice(-400)
        console.log(width + 'px: ' + line)
        assert(line.startsWith('PASS boki'), line)
        chapters = line.match(/chapters=([\d/]+) opening=(true|false)/)
    }
    // Resume: a save that ended on an area without material, and one paused mid-lesson.
    const resume = `;(()=>{try{
const ok=(t,m)=>{if(!t)throw Error(m)}
ok(s.page==='areas'&&area===5,'reopens on the saved empty area')
document.querySelector('[data-go="area-0"]').click()
ok(s.page==='list'&&lessonState(0)==='resume','lesson 1 resumes')
document.querySelector('[data-go="start-0"]').click()
ok(s.page==='lesson'&&s.id===0&&s.pos===2&&s.health===90,'resumed position and HP')
document.body.insertAdjacentHTML('beforeend','<pre id="testResult">PASS resume</pre>')
}catch(e){document.body.insertAdjacentHTML('beforeend','<pre id="testResult">FAIL resume '+e.stack+'</pre>')}})()`
    const state = {version:'boki3-1',area:5,chapter:0,stamina:{count:4,next:Date.now()+1e7,started:[0]},
        progress:{0:{v:7,page:'list',done:0,claimed:false,reviewed:false,resume:{0:{id:0,correct:1,missed:1,session:null,pos:2,
        answer:-1,order:[],choiceCount:0,assisted:true,pending:[1],review:false,resumeAt:null,health:90,maxHealth:100,hint:false,
        chain:0,best:1,skill:'',turns:[],reduction:0,effect:null}}}}}
    writeFileSync(js, 'window.courseState=' + JSON.stringify(state) + ';\n' +
        original.replace(/\}\)\(\)\s*$/, () => resume + '\n})()'))
    {
        const result = execFileSync('/Applications/Google Chrome.app/Contents/MacOS/Google Chrome', [
            '--headless', '--force-prefers-reduced-motion', '--no-first-run', '--user-data-dir=' + join(temp, 'chrome'),
            '--window-size=390,844', '--virtual-time-budget=4000', '--dump-dom', pathToFileURL(join(dir, 'index.html')).href
        ], { encoding: 'utf8', stdio: ['ignore', 'pipe', 'ignore'], timeout: 90000, maxBuffer: 8000000 })
        const line = (result.match(/<pre id="testResult">([\s\S]*?)<\/pre>/) || [])[1] || result.slice(-400)
        console.log('resume: ' + line)
        assert(line.startsWith('PASS resume'), line)
    }
    // Native manifest must match the JS material.
    const manifest = JSON.parse(readFileSync(join(bundle, 'content', 'manifest.json'), 'utf8'))
    assert.equal(manifest.chapters.length, 12)
    assert(manifest.chapters.every((n, i) => Number.isInteger(n) && n >= 0 && n <= (i === 0 ? 8 : 5)))
    assert.equal(manifest.chapters.join('/'), chapters[1], 'manifest.json chapters differ from content/*.js')
    assert.equal(String(manifest.opening), chapters[2], 'manifest.json opening differs from content/*.js')
    console.log('manifest OK')
} finally {
    rmSync(temp, { recursive: true, force: true })
}
