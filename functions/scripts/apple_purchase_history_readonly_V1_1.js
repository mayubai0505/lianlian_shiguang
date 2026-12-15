'use strict';
// V1.1: modular Firebase Admin SDK; offline dependency preflight.
// Local operator-only audit. No Firestore mutations or Apple POST requests.
const crypto = require('node:crypto');
const fs = require('node:fs');
const path = require('node:path');
const PROJECT = 'lianlianshiguang';
const BUNDLE = 'com.yubaimo.lianlianshiguang.mac';
const APPLE_APP_ID = 6773677178;
const TARGET_SKU = 'com.lianlian.points_590';
const hash = s => crypto.createHash('sha256').update(s).digest('hex');
const masked = id => '…'+id.slice(-6)+' / '+hash(id).slice(0,10);
function accountToken(uid) {
  const h=hash(`lianlian:apple:${uid}`).slice(0,32).split('');
  h[12]='8'; h[16]=((parseInt(h[16],16)&3)|8).toString(16);
  const s=h.join(''); return `${s.slice(0,8)}-${s.slice(8,12)}-${s.slice(12,16)}-${s.slice(16,20)}-${s.slice(20)}`;
}
function dateRange(day) {
  if (!/^\d{4}-\d{2}-\d{2}$/.test(day)) throw Error('BAD_DATE');
  const start=Date.parse(day+'T00:00:00+08:00');
  if (!Number.isFinite(start)||new Date(start+8*3600000).toISOString().slice(0,10)!==day||start>Date.now()) throw Error('BAD_DATE');
  return {startDate:start,endDate:Math.min(start+86400000-1,Date.now())};
}
function classify(v, receipt, log, review, uid) {
  if ((receipt && receipt.uid!==uid) || (v.appAccountToken && v.appAccountToken.toLowerCase()!==accountToken(uid))) return 'OTHER_OR_MISMATCHED_ACCOUNT';
  if (v.revocationDate!=null) return 'REVOKED';
  if (review) return 'REFUND_REVIEW';
  if (v.type!=='Consumable'||v.quantity!==1||v.inAppOwnershipType==='FAMILY_SHARED') return 'UNSUPPORTED_TRANSACTION';
  if (receipt) {
    if (receipt.productId!==v.productId || String(receipt.transactionId)!==String(v.transactionId)) return 'LEDGER_CONFLICT';
    if (receipt.status==='manually_fulfilled') return 'MANUALLY_FULFILLED';
    if (receipt.status==='fulfilled'&&log&&log.productId===v.productId&&String(log.purchaseId)===String(v.transactionId)&&log.type==='purchase') return 'FULFILLED_WITH_LOG';
    return 'RECEIPT_NEEDS_REVIEW';
  }
  if (log) return 'LOG_WITHOUT_RECEIPT';
  if (!v.appAccountToken) return 'UNBOUND_NEEDS_REVIEW';
  return 'VERIFIED_BOUND_NO_LEDGER';
}
async function readHistory({seeds,client,verifier,range,version,onProgress=()=>{}}) {
  const found=new Map(); let pages=0, failedSeeds=0, invalidSignatures=0, completedSeeds=0;
  for (let i=0;i<seeds.length;i++) {
    let revision=null; const seen=new Set();
    try {
      for(let page=0;;page++) {
        if(page>=30) throw Error('PAGE_CAP');
        const r=await client.getTransactionHistory(seeds[i],revision,range,version); pages++;
        if (!Array.isArray(r.signedTransactions) || typeof r.hasMore!=='boolean') throw Error('BAD_RESPONSE');
        for (const signed of r.signedTransactions) {
          let v; try { v=await verifier.verifyAndDecodeTransaction(signed); }
          catch (_) { invalidSignatures++; continue; }
          if(v.environment!=='Production'||v.bundleId!==BUNDLE||!/^\d+$/.test(String(v.transactionId))||!Number.isFinite(v.purchaseDate)) { invalidSignatures++; continue; }
          if(v.purchaseDate<range.startDate||v.purchaseDate>range.endDate) continue;
          const id=String(v.transactionId), prev=found.get(id);
          if (!prev || (v.signedDate||0)>(prev.signedDate||0)) found.set(id,v);
        }
        if(!r.hasMore) break;
        if(typeof r.revision!=='string'||!r.revision||seen.has(r.revision)) throw Error('BAD_REVISION');
        seen.add(r.revision); revision=r.revision;
      }
      completedSeeds++; onProgress({seed:i+1,status:'OK'});
    } catch(e) {
      failedSeeds++; onProgress({seed:i+1,status:'FAILED',httpStatus:Number.isInteger(e.httpStatusCode)?e.httpStatusCode:null,appleError:Number.isInteger(e.apiError)?e.apiError:null});
    }
  }
  return {found,pages,failedSeeds,invalidSignatures,completedSeeds};
}
async function selfTest(){
  const assert=require('node:assert/strict'); const uid='test_user', id='123456789', token=accountToken(uid);
  const v={transactionId:id,productId:TARGET_SKU,environment:'Production',bundleId:BUNDLE,type:'Consumable',quantity:1,appAccountToken:token,purchaseDate:100,signedDate:1};
  const receipt={uid,productId:TARGET_SKU,transactionId:id,status:'fulfilled'}, log={type:'purchase',productId:TARGET_SKU,purchaseId:id};
  const checks=[ [v,null,null,null,'VERIFIED_BOUND_NO_LEDGER'],[v,receipt,log,null,'FULFILLED_WITH_LOG'],[v,receipt,null,null,'RECEIPT_NEEDS_REVIEW'],[v,null,log,null,'LOG_WITHOUT_RECEIPT'],[{...v,appAccountToken:undefined},null,null,null,'UNBOUND_NEEDS_REVIEW'],[{...v,appAccountToken:accountToken('other')},null,null,null,'OTHER_OR_MISMATCHED_ACCOUNT'],[v,{...receipt,uid:'other'},null,null,'OTHER_OR_MISMATCHED_ACCOUNT'],[{...v,revocationDate:100},null,null,null,'REVOKED'],[v,null,null,{},'REFUND_REVIEW'],[v,{...receipt,status:'manually_fulfilled'},null,null,'MANUALLY_FULFILLED'],[{...v,quantity:2},null,null,null,'UNSUPPORTED_TRANSACTION'],[v,{...receipt,productId:'bad'},log,null,'LEDGER_CONFLICT'] ];
  for (const [a,b,c,d,expected] of checks) assert.equal(classify(a,b,c,d,uid),expected);
  let calls=0;
  const results=await readHistory({seeds:['1','2'],client:{async getTransactionHistory(seed,revision,range,version){calls++;assert.equal(version,'v2');return revision?{hasMore:false,signedTransactions:[v]}:{hasMore:true,revision:'r',signedTransactions:[v,{...v,transactionId:'9',purchaseDate:500},'invalid']};}},verifier:{async verifyAndDecodeTransaction(x){if(x==='invalid')throw Error();return x;}},range:{startDate:0,endDate:200},version:'v2'});
  assert.equal(calls,4);assert.equal(results.found.size,1);assert.equal(results.invalidSignatures,2);assert.equal(results.completedSeeds,2);
  assert.equal(dateRange('2026-11-01').startDate,Date.parse('2026-10-31T16:00:00Z'));assert.throws(()=>dateRange('2026-02-30'));
  console.log('PASS: 12 classification cases + pagination/dedup/signature rejection/date tests (mock only).');
}
// This preflight initializes only local SDK objects; it does not request a token or perform a Firestore read.
function loadDependencies(){
  const {initializeApp,applicationDefault,deleteApp}=require('firebase-admin/app');
  const {getFirestore}=require('firebase-admin/firestore');
  const {GoogleAuth}=require('google-auth-library');
  const {AppStoreServerAPIClient,SignedDataVerifier,Environment,GetTransactionHistoryVersion}=require('@apple/app-store-server-library');
  if (![initializeApp,applicationDefault,deleteApp,getFirestore,GoogleAuth,AppStoreServerAPIClient,SignedDataVerifier].every(x=>typeof x==='function') || Environment?.PRODUCTION!=='Production'||GetTransactionHistoryVersion?.V2!=='v2') throw Error('SDK_EXPORT_MISMATCH');
  return {initializeApp,applicationDefault,deleteApp,getFirestore,GoogleAuth,AppStoreServerAPIClient,SignedDataVerifier,Environment,GetTransactionHistoryVersion};
}
function readRoot(){const root=fs.readFileSync(path.join(__dirname,'../src/payments/certs/AppleRootCA-G3.cer'));new crypto.X509Certificate(root);return root;}
async function checkDependencies(){
  const d=loadDependencies(); readRoot();
  // Construct lazy ADC and Firestore objects only; no token request or query.
  const app=d.initializeApp({credential:d.applicationDefault(),projectId:PROJECT},'apple-audit-offline-check');
  try {const db=d.getFirestore(app);if(typeof db.collection!=='function'||typeof db.getAll!=='function')throw Error('SDK_EXPORT_MISMATCH');}
  finally {await d.deleteApp(app);}
  console.log('PASS: modular Firebase Admin initialization, Firestore client, Apple SDK exports and root certificate (offline; no reads or writes).');
}
function safeError(e){
  const code=typeof e.code==='number'?e.code:typeof e.code==='string'&&/^(?:[A-Z][A-Z0-9_]{0,55}|(?:app|firestore|auth)\/[a-z0-9-]{1,55})$/.test(e.code)?e.code:null;
  const reason=['RECEIPT_CAP','SEED_CAP','BAD_SECRET_FORMAT','SDK_EXPORT_MISMATCH','OFFLINE_CHECK_NO_TOKEN'].includes(e.message)?e.message:e instanceof TypeError?'TYPE_ERROR':undefined;
  return {code,httpStatus:Number.isInteger(e.response?.status)?e.response.status:null,reason};
}
async function main(){
  const args=process.argv.slice(2);
  if(args.length===1&&args[0]==='--self-test') return selfTest();
  if(args.length===1&&args[0]==='--check-dependencies') {try{return await checkDependencies();}catch(e){console.error('STOP',JSON.stringify({stage:'offline_preflight',...safeError(e)}));process.exitCode=1;return;}}
  if(args.length!==4||args[0]!=='--uid'||args[2]!=='--date'||! /^[A-Za-z0-9_-]{1,128}$/.test(args[1])) throw Error('USAGE: node apple_purchase_history_readonly_V1.js --uid <UID> --date YYYY-MM-DD');
  const uid=args[1], range=dateRange(args[3]);
  if(process.env.FIRESTORE_EMULATOR_HOST) throw Error('UNSET_FIRESTORE_EMULATOR_HOST_FIRST');
  let stage='dependencies', app=null, cleanup=null;
  try {
    const {initializeApp,applicationDefault,deleteApp,getFirestore,GoogleAuth,AppStoreServerAPIClient,SignedDataVerifier,Environment,GetTransactionHistoryVersion}=loadDependencies();
    cleanup=deleteApp;
    stage='root_certificate';
    const root=readRoot();
    stage='firebase_initialization';
    app=initializeApp({credential:applicationDefault(),projectId:PROJECT});
    const db=getFirestore(app);
    stage='find_prior_receipts';
    const docs=await db.collection('apple_iap_receipts').where('uid','==',uid).limit(101).get();
    if(docs.size>100) throw Error('RECEIPT_CAP');
    const seeds=[...new Set(docs.docs.map(d=>d.data()).filter(r=>r.uid===uid&&r.environment==='Production'&&['fulfilled','manually_fulfilled'].includes(r.status)&&/^\d+$/.test(String(r.transactionId))).map(r=>String(r.transactionId)))];
    console.log('READ ONLY | Production | '+args[3]+' Asia/Taipei | prior verified-ledger seeds: '+seeds.length);
    if(!seeds.length) {console.log('NO_PRODUCTION_SEED: check UID and old receipts. No Apple query performed.');return;}
    if(seeds.length>20) throw Error('SEED_CAP');
    stage='secret_access';
    const auth=new GoogleAuth({scopes:['https://www.googleapis.com/auth/cloud-platform']}); const g=await auth.getClient();
    const secret=async name=>{const response=await g.request({url:`https://secretmanager.googleapis.com/v1/projects/${PROJECT}/secrets/${name}/versions/latest:access`,method:'GET',timeout:20000});return Buffer.from(response.data.payload.data,'base64').toString('utf8').trim();};
    const [key,kid,issuer]=await Promise.all(['APPLE_IAP_PRIVATE_KEY','APPLE_IAP_KEY_ID','APPLE_IAP_ISSUER_ID'].map(secret));
    if(!key.includes('-----BEGIN PRIVATE KEY-----')||! /^[A-Z0-9]{10}$/.test(kid)||! /^[a-fA-F0-9-]{36}$/.test(issuer)) throw Error('BAD_SECRET_FORMAT');
    stage='apple_history';
    const client=new AppStoreServerAPIClient(key,kid,issuer,BUNDLE,Environment.PRODUCTION);
    const verifier=new SignedDataVerifier([root],true,Environment.PRODUCTION,BUNDLE,APPLE_APP_ID);
    const history=await readHistory({seeds,client,verifier,range,version:GetTransactionHistoryVersion.V2,onProgress:r=>console.log('APPLE_QUERY',JSON.stringify(r))});
    stage='ledger_check';
    const counts={}; let targetMatches=0,targetMissingLedger=0,targetUnbound=0;
    for(const [id,v] of history.found){
      const k=hash('Production:'+id), receiptRef=db.collection('apple_iap_receipts').doc(k);
      const [r,l,q]=await db.getAll(receiptRef,db.collection('users').doc(uid).collection('flower_logs').doc('apple_'+k),db.collection('iap_payment_review').doc('refund_apple_'+k));
      const status=classify(v,r.exists?r.data():null,l.exists?l.data():null,q.exists?q.data():null,uid);
      counts[status]=(counts[status]||0)+1;
      // Do not expose other app accounts' transaction details.
      if(status==='OTHER_OR_MISMATCHED_ACCOUNT') continue;
      const bound=!!v.appAccountToken&&v.appAccountToken.toLowerCase()===accountToken(uid);
      const target=v.productId===TARGET_SKU;
      if(target&&bound)targetMatches++;
      if(target&&status==='VERIFIED_BOUND_NO_LEDGER')targetMissingLedger++;
      if(target&&status==='UNBOUND_NEEDS_REVIEW')targetUnbound++;
      console.log('TRANSACTION',JSON.stringify({id:masked(id),purchaseTimeTaipei:new Date(v.purchaseDate+8*3600000).toISOString().replace('Z','+08:00'),productId:v.productId,quantity:v.quantity??null,accountTokenMatches:bound,status}));
    }
    console.log('SUMMARY',JSON.stringify({seeds:seeds.length,completedSeeds:history.completedSeeds,failedSeeds:history.failedSeeds,pages:history.pages,invalidSignatures:history.invalidSignatures,verifiedTransactions:history.found.size,targetMatches,targetMissingLedger,targetUnbound,counts,complete:history.failedSeeds===0&&history.invalidSignatures===0}));
    console.log('READ ONLY COMPLETE. No writes. No grants. No refunds.');
    if(history.failedSeeds||history.invalidSignatures)process.exitCode=2;
  }catch(e){ // Never print raw SDK errors, request headers, secrets or signed payloads.
    console.error('STOP',JSON.stringify({stage,...safeError(e)}));process.exitCode=1;
  }finally{
    if(app&&cleanup)try{await cleanup(app);}catch(e){console.error('STOP',JSON.stringify({stage:'firebase_cleanup',...safeError(e)}));process.exitCode=1;}
  }
}
main().catch(e=>{console.error('STOP:',e.message==='BAD_DATE'?'BAD_DATE':e.message.startsWith('USAGE:')?e.message:'Invalid arguments or local setup.');process.exitCode=1;});
