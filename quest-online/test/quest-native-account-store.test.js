const test=require('node:test');const assert=require('node:assert/strict');
const {createNativeAccountStore}=require('../quest-native-account-store');
const config={databaseURL:'https://own-default-rtdb.firebaseio.com',projectID:'own',emulatorHost:'',getAccessToken:async()=>'private-token'};
function response(value,{status=200,etag='revision-1'}={}){return {ok:status>=200&&status<300,status,headers:{get:()=>etag},json:async()=>value};}
test('legacy CAS preserves a concurrent update before issuing a write',async()=>{
 const requests=[];const store=createNativeAccountStore({...config,fetchImpl:async(url,options)=>{requests.push(options);return response({count:2});}});
 assert.equal(await store.compareAndSet('guilds/ownGuild',{count:1},null),false);assert.equal(requests.length,1);
});
test('legacy CAS uses the exact ETag and reports an atomic write race',async()=>{
 const requests=[];const store=createNativeAccountStore({...config,fetchImpl:async(url,options)=>{requests.push({url,...options});return options.method==='GET'?response({count:1}):response(null,{status:412});}});
 assert.equal(await store.compareAndSet('guilds/ownGuild',{count:1},{count:0}),false);
 assert.equal(requests[1].headers['if-match'],'revision-1');assert.equal(requests[1].body,'{"count":0}');
 assert.equal(requests[1].url.includes('private-token'),false);
});
test('legacy reads and deletes accept only explicit scoped roots and encode path segments',async()=>{
 const urls=[];const store=createNativeAccountStore({...config,fetchImpl:async(url,options)=>{urls.push({url,...options});return response(null);}});
 for(const path of ['','users','users/owner/../other','unknown/owner','guilds/','guilds/a#b'])await assert.rejects(store.get(path));
 assert.equal(urls.length,0);await store.remove('guildIndex/日本語/guild');
 assert.equal(urls[0].url,'https://own-default-rtdb.firebaseio.com/guildIndex/%E6%97%A5%E6%9C%AC%E8%AA%9E/guild.json');assert.equal(urls[0].method,'DELETE');
});
test('owner-disabled database status remains visible to durable deferral',async()=>{
 const store=createNativeAccountStore({...config,fetchImpl:async()=>response(null,{status:423})});await assert.rejects(store.get('users/owner'),error=>error.status===423);
});
test('legacy requests enforce a small concurrency budget',async()=>{
 let active=0,maximum=0;const store=createNativeAccountStore({...config,maxConcurrent:2,fetchImpl:async()=>{maximum=Math.max(maximum,++active);await new Promise(resolve=>setTimeout(resolve,5));active--;return response(null);}});
 await Promise.all(Array.from({length:7},(_,i)=>store.get('friends/user'+i)));assert.equal(maximum,2);
});
