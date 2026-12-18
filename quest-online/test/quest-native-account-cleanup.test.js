const test = require('node:test');
const assert = require('node:assert/strict');
const {createNativePathRemover, createNativeAccountMarker, buildNativeAccountCleanup} = require('../quest-native-account-cleanup');
function fixture(failure) {
  const rows = new Map([['other', {nativeDataPending: true}]]); const calls = [];
  const firestore = {collection: name => { assert.equal(name, 'questAccountDeletionTasks'); return {doc: uid => ({
    set: async data => rows.set(uid, {...rows.get(uid), ...data}), delete: async () => rows.delete(uid),
  })}; }};
  const cleanup = buildNativeAccountCleanup({firestore, paths: ['users', 'localBackupsV1'], now: () => 123,
    removeNativePath: async segments => { calls.push(segments); if (failure) throw failure(segments); }});
  return {rows, calls, cleanup};
}
test('only known roots for the deleted UID are removed, and success clears its private task', async () => {
  const f = fixture(); assert.deepEqual(await f.cleanup('owner'), {completed: true, deferred: false});
  assert.deepEqual(f.calls, [['users', 'owner'], ['localBackupsV1', 'owner']]);
  assert.equal(f.rows.has('owner'), false); assert.equal(f.rows.has('other'), true);
  await f.cleanup('owner'); assert.equal(f.rows.has('other'), true);
});
test('owner-disabled database is durably deferred without an internal retry loop', async () => {
  const f = fixture(() => Object.assign(new Error('disabled'), {status: 423}));
  assert.deepEqual(await f.cleanup('owner'), {completed: false, deferred: true});
  assert.equal(f.calls.length, 2); assert.equal(f.rows.get('owner').nativeDataPending, true);
  assert.equal(f.rows.get('owner').state, 'databaseDisabled');
});
test('transient errors keep a private pending record and request the existing function retry', async () => {
  const f = fixture(() => Object.assign(new Error('unavailable'), {status: 503}));
  await assert.rejects(f.cleanup('owner'), AggregateError); assert.equal(f.calls.length, 2);
  assert.equal(f.rows.get('owner').state, 'retrying');
});
test('a permission error is not hidden by a second disabled-database response', async () => {
  const f = fixture(([root]) => Object.assign(new Error('failure'), {status: root === 'users' ? 403 : 423}));
  await assert.rejects(f.cleanup('owner'), AggregateError); assert.equal(f.rows.get('owner').state, 'retrying');
});
test('invalid deletion UID is rejected before all storage access', async () => {
  const f = fixture(); for (const uid of [null, '', 'owner/other', 'a'.repeat(129)]) await assert.rejects(f.cleanup(uid));
  assert.equal(f.calls.length, 0); assert.equal(f.rows.size, 1);
});
test('production REST deletion uses a bounded request and keeps credentials out of its URL', async () => {
  const requests = [];
  const remove = createNativePathRemover({databaseURL: 'https://own-default-rtdb.firebaseio.com', projectID: 'own', emulatorHost: '',
    getAccessToken: async () => 'private-token', fetchImpl: async (url, options) => { requests.push({url, options}); return {ok: true}; }});
  await remove(['users', 'own uid']);
  assert.equal(requests[0].url, 'https://own-default-rtdb.firebaseio.com/users/own%20uid.json');
  assert.equal(requests[0].options.headers.Authorization, 'Bearer private-token');
  assert.equal(requests[0].options.method, 'DELETE'); assert.ok(requests[0].options.signal instanceof AbortSignal);
});
test('emulator deletion uses the explicit project namespace and never requests ADC', async () => {
  let count = 0;
  const remove = createNativePathRemover({databaseURL: 'https://own-default-rtdb.firebaseio.com', projectID: 'own', emulatorHost: '127.0.0.1:19000',
    getAccessToken: async () => { throw new Error('Unexpected ADC'); }, fetchImpl: async (url, options) => {
      count++; assert.equal(url, 'http://127.0.0.1:19000/users/owner.json?ns=own-default-rtdb'); assert.equal(options.headers.Authorization, 'Bearer owner'); return {ok: true}; }});
  await remove(['users', 'owner']); assert.equal(count, 1);
});
test('HTTP failures retain only their status and path/database mismatches fail closed', async () => {
  const config = {databaseURL: 'https://own-default-rtdb.firebaseio.com', projectID: 'own', emulatorHost: '', getAccessToken: async () => 'private-token', fetchImpl: async () => ({ok: false, status: 423})};
  const remove = createNativePathRemover(config);
  await assert.rejects(remove(['users', 'owner']), error => error.status === 423 && !error.message.includes('private-token'));
  for (const segments of [[], ['users'], ['users/other', 'owner'], ['users', 'owner/other']]) await assert.rejects(remove(segments));
  assert.throws(() => createNativePathRemover({...config, projectID: 'other'}));
  assert.throws(() => createNativePathRemover({...config, databaseURL: 'http://own-default-rtdb.firebaseio.com'}));
});
test('optional native tombstone is written before every owner-path deletion', async () => {
  const steps=[];
  const config={databaseURL:'https://own-default-rtdb.firebaseio.com',projectID:'own',emulatorHost:'',getAccessToken:async()=>'private-token',
    fetchImpl:async(url,options)=>{steps.push({url,...options});return {ok:true};}};
  const f=fixture();
  const cleanup=buildNativeAccountCleanup({firestore:{collection:()=>({doc:()=>({set:async()=>{},delete:async()=>{}})})},
    paths:['users'],removeNativePath:createNativePathRemover(config),markNativeAccountDeleted:createNativeAccountMarker(config)});
  await cleanup('owner');
  assert.equal(steps[0].url,'https://own-default-rtdb.firebaseio.com/deletedAccountsV1/owner.json');
  assert.equal(steps[0].method,'PUT');assert.equal(steps[0].body,'true');
  assert.equal(steps[1].method,'DELETE');
});
test('a disabled marker is deferred without attempting to delete the native profile', async () => {
  let deleted=0;let record;
  const cleanup=buildNativeAccountCleanup({firestore:{collection:()=>({doc:()=>({set:async value=>{record={...record,...value};},delete:async()=>{throw new Error('Unexpected task removal');}})})},
    paths:['users'],removeNativePath:async()=>{deleted++;},markNativeAccountDeleted:async()=>{throw Object.assign(new Error('disabled'),{status:423});}});
  assert.deepEqual(await cleanup('owner'),{completed:false,deferred:true});
  assert.equal(deleted,0);assert.equal(record.state,'databaseDisabled');
});
test('legacy relationship preparation runs after the marker and before native indices disappear', async () => {
  const calls=[];
  const cleanup=buildNativeAccountCleanup({firestore:{collection:()=>({doc:()=>({set:async()=>{},delete:async()=>{}})})},paths:['users'],
    markNativeAccountDeleted:async uid=>calls.push('marker:'+uid),prepareNativeAccountCleanup:async uid=>calls.push('legacy:'+uid),removeNativePath:async()=>calls.push('delete')});
  await cleanup('owner');assert.deepEqual(calls,['marker:owner','legacy:owner','delete']);
});
