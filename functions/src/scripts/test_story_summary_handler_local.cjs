'use strict';
// Local integration tests: actual handler, cursor/lease implementation, fake Firestore and provider.
const assert=require('node:assert/strict');
const Module=require('node:module');
const originalLoad=Module._load;
class TS {constructor(seconds,nanoseconds=0){this.seconds=seconds;this.nanoseconds=nanoseconds;} toMillis(){return this.seconds*1000+this.nanoseconds/1e6;} static fromMillis(n){return new TS(Math.floor(n/1000),Math.floor(n%1000)*1e6)}}
Module._load=function(id,...args){if(id==='firebase-admin/firestore')return {FieldPath:{documentId:()=> '__id__'},Timestamp:TS};return originalLoad.call(this,id,...args);};
const {createStorySummaryFunction}=require('../src/memory/story_summary');
Module._load=originalLoad;
const data=new Map();let version=100;const versions=new Map();
const room='artifacts/lianlianshiguang/chat_sessions/room';const session='users/uid/friendships/char/chat_sessions/room';const memory=session+'/memory_context/recent';const lease=session+'/summary_control/lease';
const inc=Symbol('increment'),del=Symbol('delete');
const FV={increment:n=>({[inc]:n}),delete:()=>del,serverTimestamp:()=>TS.fromMillis(Date.now())};
function merge(old,v){const o={...old};for(const [k,x] of Object.entries(v)){if(x===del)delete o[k];else if(x&&typeof x==='object'&&inc in x)o[k]=Number(o[k]||0)+x[inc];else if(x&&typeof x==='object'&&!Array.isArray(x)&&!(x instanceof TS))o[k]=merge(o[k]||{},x);else o[k]=x;}return o;}
function save(path,v,combine=true){data.set(path,combine?merge(data.get(path)||{},v):v);versions.set(path,new TS(++version));}
function snap(path){return {id:path.split('/').pop(),ref:ref(path),exists:data.has(path),data:()=>data.get(path),updateTime:versions.get(path)};}
function ref(path){return {path,id:path.split('/').pop(),collection:x=>query(path+'/'+x),get:async()=>snap(path),set:async(v,opt)=>save(path,v,opt?.merge===true)};}
function query(path,opts={}){return {doc:x=>ref(path+'/'+x),orderBy:(k,dir)=>query(path,{...opts,desc:opts.desc||dir==='desc'}),limit:n=>query(path,{...opts,limit:n}),startAfter:(at,id)=>query(path,{...opts,after:[at,id]}),startAt:at=>query(path,{...opts,start:at}),where:(field,op,at)=>query(path,{...opts,where:[field,at]}),get:async()=>{let docs=[...data.keys()].filter(p=>p.startsWith(path+'/')&&!p.slice(path.length+1).includes('/')).map(snap);const t=d=>d.data().timestamp?.toMillis?.()||d.data().createdAt?.toMillis?.()||0;docs.sort((a,b)=>t(a)-t(b)||a.id.localeCompare(b.id));if(opts.desc)docs.reverse();if(opts.after)docs=docs.filter(d=>t(d)>opts.after[0].toMillis()||t(d)===opts.after[0].toMillis()&&d.id>opts.after[1]);if(opts.start)docs=docs.filter(d=>t(d)>=opts.start.toMillis());if(opts.where)docs=docs.filter(d=>(d.data()[opts.where[0]]?.toMillis?.()||0)>opts.where[1].toMillis());return {docs:docs.slice(0,opts.limit||9999)};}};}
const db={collection:query,runTransaction:async f=>{const staged=[];const tx={get:r=>r.get(),set:(r,v,o)=>staged.push(()=>save(r.path,v,o?.merge===true)),update:(r,v)=>staged.push(()=>save(r.path,v)),create:(r,v)=>staged.push(()=>{assert(!data.has(r.path),'duplicate create');save(r.path,v,false);})};const result=await f(tx);staged.forEach(fn=>fn());return result;}};
const handler=createStorySummaryFunction({onRequest:(_o,f)=>f,openRouterApiKey:{value:()=> 'test-only'},cors:(q,s,f)=>f(),getAuth:()=>({verifyIdToken:async()=>({uid:'uid'})}),db,FieldValue:FV});
let calls=0,providerMode='403';global.fetch=async()=>{calls++;if(providerMode==='403')return {ok:false,status:403,json:async()=>({error:{code:403,message:'content policy'}})};if(providerMode==='503')return {ok:false,status:503,json:async()=>({error:{code:503,message:'unavailable'}})};if(providerMode==='refusal')return {ok:true,status:200,json:async()=>({choices:[{finish_reason:'stop',message:{refusal:'refused',content:'{"content":"x","factualContent":"y"}'}}]})};return {ok:true,status:200,json:async()=>({choices:[{finish_reason:'stop',message:{content:JSON.stringify({content:'故事摘要',factualContent:'確定事件'})}}]})};};
function seed(){data.clear();versions.clear();calls=0;save(room,{userId:'uid',characterId:'char'},false);for(let i=0;i<4;i++)save(room+'/messages/m'+i,{timestamp:new TS(1+i),sender:i%2?'ai':'user',text:'test '+i},false);}
async function run(){const res={statusCode:0,body:null,status(n){this.statusCode=n;return this;},json(v){this.body=v;return this;}};await handler({headers:{authorization:'Bearer test'},body:{characterId:'char',sessionId:'room'}},res);return res;}
function expire(){save(lease,{nextAllowedAt:0,summaryDeferredUntil:0,until:0});}
(async()=>{seed();providerMode='403';let r=await run();assert.equal(r.statusCode,422);assert.equal(r.body.retryable,false);assert.equal(calls,1);assert(!data.has(memory));assert.equal([...data.keys()].filter(x=>x.includes('/summary_batches/')).length,0);assert.equal(data.get(lease).token,undefined);console.log('PASS policy rejection retains cursor and releases lease');
r=await run();assert.equal(r.body.reason,'summary_deferred');assert.equal(calls,1);console.log('PASS repeat request uses server cooldown, no provider call');
// A later operator-authorized retry after the cooldown, not a bypass of the refusal.
expire();providerMode='ok';r=await run();assert.equal(r.statusCode,200);assert.equal(r.body.processedMessages,4);assert.equal(data.get(memory).sourceCursor.id,'m3');assert.equal(data.get(memory).revision,1);assert.equal([...data.keys()].filter(x=>x.includes('/summary_batches/')).length,1);console.log('PASS later successful batch commits exact cursor');
expire();r=await run();assert.equal(r.body.reason,'not_enough_messages');assert.equal(calls,2);assert.equal(data.get(memory).revision,1);console.log('PASS already processed history does not duplicate batch');
seed();providerMode='503';r=await run();assert.equal(r.statusCode,503);assert.equal(r.body.retryable,true);assert(!data.has(memory));assert.equal(calls,1);console.log('PASS transient 503 retains batch and requests delayed retry');
seed();providerMode='refusal';r=await run();assert.equal(r.statusCode,422);assert.equal(r.body.retryable,false);assert(!data.has(memory));assert.equal(calls,1);console.log('PASS HTTP 200 refusal is never committed or retried');
console.log('TOTAL 6');})().catch(e=>{console.error(e);process.exitCode=1});
