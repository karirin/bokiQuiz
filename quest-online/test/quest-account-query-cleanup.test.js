const test = require('node:test');
const assert = require('node:assert/strict');
const {buildQuestAccountCleanup} = require('../quest-account-cleanup');

test('hashed private wallet audit records are purged in owner-only bounded batches', async () => {
  const values = new Map(); const batches = []; const roots = [];
  for (let index = 0; index < 251; index++) values.set('questNativeReferralWalletReceipts/hash' + index, {uid:'owner', rewardID:'qa'});
  values.set('questNativeReferralWalletReceipts/unrelated', {uid:'other', rewardID:'keep'});
  function ref(path) {
    return {path, get:async () => ({exists:values.has(path),data:() => values.get(path)}),
      set:async (value,options) => values.set(path,options?.merge?{...values.get(path),...value}:value), delete:async () => values.delete(path)};
  }
  const store = {
    collection(name) { return {doc:uid => ref(name+'/'+uid),where(field,op,uid) {
      assert.equal(field,'uid');assert.equal(op,'==');assert.equal(uid,'owner');
      return {limit(size) { assert.equal(size,250); return {get:async () => ({docs:[...values].filter(([key,value]) => key.startsWith(name+'/')&&value.uid===uid).slice(0,size).map(([key]) => ({ref:ref(key)}))})};}};
    }};},
    recursiveDelete:async reference => roots.push(reference.path),
    runTransaction:async action => action({get:reference=>reference.get(),set:(reference,data,options)=>reference.set(data,options)}),
    batch() { const pending=[];return {delete(reference){pending.push(reference.path);return this;},async commit(){
      assert.ok(values.has('questDeletedAccounts/owner'),'private tombstone precedes purge');
      batches.push(pending.length);for(const key of pending)values.delete(key);
    }};},
  };
  const cleanup=buildQuestAccountCleanup({firestore:()=>store,projectID:'demo-test',databaseURL:'https://demo-test-default-rtdb.firebaseio.com',
    getAccessToken:async()=>'',ownerRoots:['users'],privateCollections:['privateBackup'],
    privateUserQueryCollections:['questNativeReferralWalletReceipts'],nativeStore:{get:async()=>null,remove:async()=>{},compareAndSet:async()=>true},
    removeNativePath:async path=>roots.push(path.join('/'))});
  const result=await cleanup({uid:'owner'});
  assert.equal(result.completed,true);assert.deepEqual(batches,[250,1]);
  assert.deepEqual(values.get('questNativeReferralWalletReceipts/unrelated'),{uid:'other',rewardID:'keep'});
  assert.equal([...values].filter(([key])=>key.startsWith('questNativeReferralWalletReceipts/')).length,1);
  assert.ok(values.has('questDeletedAccounts/owner'));assert.equal(values.has('questAccountDeletionTasks/owner'),false);
  assert.deepEqual(roots,['privateBackup/owner','users/owner']);
});

test('query collection configuration rejects unscoped paths before deleting anything', () => {
  assert.throws(()=>buildQuestAccountCleanup({firestore:()=>({}),projectID:'demo-test',databaseURL:'https://demo-test-default-rtdb.firebaseio.com',
    privateUserQueryCollections:['users/other'],ownerRoots:['users'],privateCollections:[]}),/Invalid private cleanup collection/);
});
