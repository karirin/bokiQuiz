const test=require('node:test');const assert=require('node:assert/strict');
const {buildQuestAccountCleanup}=require('../quest-account-cleanup');
function fixture({disabled=false}={}) {
 const rows=new Map([['localSectionBackups/owner',{private:true}],['localSectionBackups/other',{private:true}],['rankedLeagueQuizPlayers/owner',{}]]);
 const steps=[];let nativeDisabled=disabled;
 function doc(path){return {path,get:async()=>({data:()=>rows.get(path)}),set:async value=>{rows.set(path,{...rows.get(path),...value});steps.push('set:'+path);},delete:async()=>rows.delete(path)};}
 const firestore={collection:name=>({doc:uid=>doc(name+'/'+uid)}),recursiveDelete:async ref=>{steps.push('purge:'+ref.path);rows.delete(ref.path);},
  runTransaction:async action=>action({get:ref=>ref.get(),set:(ref,value)=>ref.set(value)})};
 const nativeStore={get:async path=>{assert.ok(rows.has('questDeletedAccounts/owner'),'marker must precede native reads');if(nativeDisabled)throw Object.assign(new Error('disabled'),{status:423});steps.push('get:'+path);return null;},
  compareAndSet:async()=>true,remove:async path=>steps.push('legacyRemove:'+path)};
 const cleanup=buildQuestAccountCleanup({firestore:()=>firestore,databaseURL:'https://own-default-rtdb.firebaseio.com',projectID:'own',getAccessToken:async()=>'',
  ownerRoots:['users','localBackupsV1'],privateCollections:['localSectionBackups','rankedLeagueQuizPlayers'],nativeStore,
  removeNativePath:async path=>{steps.push('nativeRemove:'+path.join('/'));}});
 return {rows,steps,cleanup,enable:()=>{nativeDisabled=false;}};
}
test('Auth deletion marks before private purge, then legacy cleanup, then known native owner paths',async()=>{
 const f=fixture();assert.deepEqual(await f.cleanup({uid:'owner'}),{completed:true,deferred:false});
 assert.equal(f.steps[0],'set:questDeletedAccounts/owner');
 assert.ok(f.steps.indexOf('purge:localSectionBackups/owner')<f.steps.findIndex(s=>s.startsWith('get:')));
 assert.ok(f.steps.indexOf('legacyRemove:friends/owner')<f.steps.indexOf('nativeRemove:users/owner'));
 assert.equal(f.rows.has('questDeletedAccounts/owner'),true);assert.equal(f.rows.has('questAccountDeletionTasks/owner'),false);
 assert.equal(f.rows.has('localSectionBackups/owner'),false);assert.equal(f.rows.has('localSectionBackups/other'),true);
});
test('disabled native database keeps a private durable task after private backups are purged',async()=>{
 const f=fixture({disabled:true});assert.deepEqual(await f.cleanup({uid:'owner'}),{completed:false,deferred:true});
 assert.equal(f.rows.get('questAccountDeletionTasks/owner').state,'databaseDisabled');assert.equal(f.steps.some(s=>s.startsWith('nativeRemove:')),false);
 assert.equal(f.rows.has('localSectionBackups/owner'),false);f.enable();
 assert.deepEqual(await f.cleanup({uid:'owner'}),{completed:true,deferred:false});assert.equal(f.rows.has('questAccountDeletionTasks/owner'),false);
});
test('invalid Auth event never reads or mutates a different UID',async()=>{
 const f=fixture();for(const uid of [null,'','owner/other','owner.other'])await assert.rejects(f.cleanup({uid}));assert.equal(f.steps.length,0);
});
