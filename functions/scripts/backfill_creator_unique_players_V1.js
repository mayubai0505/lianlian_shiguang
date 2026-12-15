'use strict';
// LLSG: one-time, repeatable historical unique players backfill. No deployment.
// Put under functions/scripts/. Dry run by default; explicit --apply for writes.
const PROJECT = 'lianlianshiguang';
const FIELDS = ['userId','characterId','sessionId','messageId','billingType','isRegenerate','isContinue','referralEligible','worldId','createdAt'];
const validId = v => typeof v === 'string' && v.length > 0 && v.length <= 512 && !v.includes('/') && v !== '.' && v !== '..' && !/^__.*__$/.test(v);
function classify(id,d,api) {
  if (!d || typeof id !== 'string' || id.startsWith('world_') || d.worldId) return 'world_or_invalid';
  if (!validId(d.userId) || !validId(d.characterId) || !validId(d.sessionId) || !validId(d.messageId)) return 'missing_ids';
  if (id !== `${d.sessionId}_${d.messageId}` || !Number.isFinite(d.createdAt?.toMillis?.())) return 'unverified_event';
  if (d.billingType !== 'chat' || d.isRegenerate !== false || d.isContinue !== false || d.referralEligible === false) return 'excluded';
  if (d.referralEligible === true && api.eligible(id,d)) return 'current';
  // Reviewed older core.js: successful regular chat event created inside the
  // same transaction as AI reply; test/Qixi excluded at event creation.
  // Older events do not prove nonempty user input as strongly as newer ones.
  if (d.referralEligible === undefined && api.eligible(id,{...d,referralEligible:true})) return 'legacy';
  return 'unverified_event';
}
async function collect(db,FieldPath,api,cap,includeLegacy,log=console.log) {
  const root=db.collection('artifacts').doc(PROJECT);
  const chars=await root.collection('public_characters').select('createdBy','isPublic','isDraft','status','name').get();
  const owners=new Map(chars.docs.filter(x=>api.publicCharacter(x.data())).map(x=>[x.id,x.data().createdBy]));
  const entries=new Map();
  const counts={scanned:0,current:0,legacy:0,legacyExcluded:0,world_or_invalid:0,missing_ids:0,unverified_event:0,excluded:0,not_current_public:0,self_play:0,duplicate_events:0};
  let earliest=Infinity,latest=-Infinity,cursor=null;
  const events=root.collection('chat_mode_events');
  for (;;) {
    let q=events.select(...FIELDS).orderBy(FieldPath.documentId()).limit(500);
    if(cursor) q=q.startAfter(cursor);
    const page=await q.get();
    if(page.empty)break;
    for(const doc of page.docs){
      if(++counts.scanned>cap)throw new Error(`Scan cap ${cap} exceeded; NO backfill writes made. Repeat with larger --max-events after reviewing read costs.`);
      const d=doc.data(),kind=classify(doc.id,d,api); counts[kind]++;
      if(kind!=='current'&&kind!=='legacy')continue;
      if(kind==='legacy'&&!includeLegacy){counts.legacyExcluded++;continue;}
      if(!owners.has(d.characterId)){counts.not_current_public++;continue;}
      if(owners.get(d.characterId)===d.userId){counts.self_play++;continue;}
      const t=d.createdAt.toMillis(); earliest=Math.min(earliest,t); latest=Math.max(latest,t);
      const key=api.markerId(d.characterId,d.userId);
      const prev=entries.get(key);
      if(prev){counts.duplicate_events++;if(prev.kind==='current'||kind==='legacy')continue;}
      entries.set(key,{key,kind,eventId:doc.id,data:{...d,referralEligible:true}});
    }
    cursor=page.docs.at(-1);
    if(counts.scanned%5000===0)log(`Scanned ${counts.scanned} events; ${entries.size} unique candidate pairs (no writes yet).`);
    if(page.size<500)break;
  }
  return {root,owners,entries:[...entries.values()],counts,earliest:Number.isFinite(earliest)?new Date(earliest).toISOString():null,latest:Number.isFinite(latest)?new Date(latest).toISOString():null};
}
async function preview(db,scan,log=console.log){
  const stats=scan.root.collection('creator_unique_stats_v1');
  const byChar=new Map(); let existing=0;
  for(let i=0;i<scan.entries.length;i+=100){
    const batch=scan.entries.slice(i,i+100);
    const refs=batch.map(e=>stats.doc(e.data.characterId).collection('players').doc(e.key));
    const snaps=await db.getAll(...refs,{fieldMask:[]});
    if(snaps.length!==batch.length)throw new Error('Unexpected marker response; no writes made.');
    for(let j=0;j<batch.length;j++){
      if(snaps[j].ref.path!==refs[j].path)throw new Error('Marker result order mismatch; no writes made.');
      const c=batch[j].data.characterId;
      const row=byChar.get(c)||{characterId:c,candidates:0,alreadyCounted:0,estimatedNew:0};row.candidates++;
      if(snaps[j].exists){row.alreadyCounted++;existing++;}else row.estimatedNew++;
      byChar.set(c,row);
    }
  }
  const result={...scan.counts,publicCharacters:scan.owners.size,charactersWithCandidates:byChar.size,uniqueCandidatePairs:scan.entries.length,alreadyCounted:existing,estimatedNew:scan.entries.length-existing,earliestEligibleEventUTC:scan.earliest,latestEligibleEventUTC:scan.latest};
  log(JSON.stringify(result,null,2));
  // Public character IDs only; never print player IDs, hashes or message bodies.
  log(JSON.stringify([...byChar.values()].sort((a,b)=>b.estimatedNew-a.estimatedNew),null,2));
  return result;
}
async function applyEntries(service,entries,log=console.log){
  let added=0,skipped=0;
  // Sequential transactions: avoid bursts/contending on a popular character's counter.
  for(const e of entries){
    if(await service.record(e.eventId,e.data))added++;else skipped++;
    if((added+skipped)%250===0)log(`Applied ${added+skipped}/${entries.length}; added ${added}, skipped ${skipped}`);
  }
  return {added,skipped};
}
async function selfTest(){
  const assert=require('node:assert/strict'),crypto=require('node:crypto');
  const api={eligible:(id,d)=>!id.startsWith('world_')&&!d.worldId&&validId(d.userId)&&validId(d.characterId)&&d.billingType==='chat'&&d.isRegenerate===false&&d.isContinue===false&&d.referralEligible===true,publicCharacter:d=>!!d&&validId(d.createdBy)&&d.isPublic!==false&&d.isDraft!==true&&d.status!=='draft',markerId:(c,u)=>crypto.createHash('sha256').update(JSON.stringify([c,u])).digest('hex')};
  const base={userId:'player',characterId:'char',sessionId:'s',messageId:'m',billingType:'chat',isRegenerate:false,isContinue:false,referralEligible:true,createdAt:{toMillis:()=>1000}};
  const legacy={...base};delete legacy.referralEligible;
  for(const [id,d,want] of [['s_m',base,'current'],['s_m',legacy,'legacy'],['world_s_m',base,'world_or_invalid'],['s_m',{...base,worldId:'w'},'world_or_invalid'],['s_m',{...base,isRegenerate:true},'excluded'],['s_m',{...base,isContinue:true},'excluded'],['s_m',{...base,referralEligible:false},'excluded'],['s_m',{...base,billingType:'gift'},'excluded'],['s_m',{...base,userId:''},'missing_ids'],['wrong',base,'unverified_event'],['s_m',{...base,createdAt:null},'unverified_event'],['s_m',{...base,referralEligible:'true'},'unverified_event']])assert.equal(classify(id,d,api),want);
  const docs=[['s_m',legacy],['s_m2',{...base,messageId:'m2'}],['s_m3',{...base,messageId:'m3',userId:'owner'}],['s_m4',{...base,messageId:'m4',userId:'p2'}],['s_m5',{...base,messageId:'m5',characterId:'deleted'}]].map(([id,d])=>({id,data:()=>d}));
  const doc=(path)=>({path,collection:n=>collection(path+'/'+n)});
  const collection=(path)=>({path,doc:n=>doc(path+'/'+n),select:()=>path.endsWith('/public_characters')?{get:async()=>({docs:[{id:'char',data:()=>({createdBy:'owner'})}]})}:{orderBy:()=>({limit:()=>({get:async()=>({docs,size:docs.length,empty:false})})})}});
  const markers=new Set([api.markerId('char','player')]);
  const db={collection,getAll:async(...args)=>args.slice(0,-1).map(ref=>({ref,exists:markers.has(ref.path.split('/').at(-1))}))};
  const scan=await collect(db,{documentId:()=>1},api,10,true,()=>{});assert.equal(scan.entries.length,2);assert.equal(scan.counts.self_play,1);assert.equal(scan.counts.not_current_public,1);assert.equal(scan.counts.duplicate_events,1);assert.equal(scan.entries[0].kind,'current');
  const p=await preview(db,scan,()=>{});assert.equal(p.estimatedNew,1);assert.equal(p.alreadyCounted,1);
  const svc={record:async(_id,d)=>{const k=api.markerId(d.characterId,d.userId);if(markers.has(k))return false;markers.add(k);return true;}};
  assert.deepEqual(await applyEntries(svc,scan.entries,()=>{}),{added:1,skipped:1});assert.deepEqual(await applyEntries(svc,scan.entries,()=>{}),{added:0,skipped:2});
  await assert.rejects(collect(db,{documentId:()=>1},api,2,true,()=>{}),/Scan cap/);
  const strict=await collect(db,{documentId:()=>1},api,10,false,()=>{});assert.equal(strict.counts.legacyExcluded,1);
  console.log('PASS: 12 event classification cases, legacy/current dedup, owner/deleted exclusions, preview, idempotent rerun, cap, strict mode. No live Firebase access.');
}
async function main(){
  const args=process.argv.slice(2);
  if(args.length===1&&args[0]==='--self-test')return selfTest();
  let project=null,cap=100000,apply=false,strict=false,dry=false;
  for(let i=0;i<args.length;i++)switch(args[i]){
    case '--project':project=args[++i];break;
    case '--max-events':cap=Number(args[++i]);break;
    case '--apply':apply=true;break;
    case '--dry-run':dry=true;break;
    case '--strict':strict=true;break;
    default:throw new Error('Unknown argument: '+args[i]);
  }
  if(project!==PROJECT||!Number.isSafeInteger(cap)||cap<1||cap>2000000||(apply&&dry))throw new Error(`Usage: node functions/scripts/backfill_creator_unique_players_V1.js --project ${PROJECT} [--dry-run|--apply] [--strict] [--max-events N]`);
  if(process.env.FIRESTORE_EMULATOR_HOST)throw new Error('FIRESTORE_EMULATOR_HOST is set; refusing ambiguous target.');
  const {initializeApp,applicationDefault}=require('firebase-admin/app');
  const {getFirestore,FieldPath,FieldValue}=require('firebase-admin/firestore');
  const api=require('../src/creator/unique_players_v1');
  if(!['eligible','markerId','publicCharacter','createCreatorUniquePlayers'].every(k=>typeof api[k]==='function'))throw new Error('V1 statistics module missing or incompatible.');
  initializeApp({credential:applicationDefault(),projectId:PROJECT});
  const db=getFirestore();
  console.log(`Project ${PROJECT} | ${apply?'APPLY':'DRY RUN: no writes'} | ${strict?'current events only':'current + reviewed legacy format'} | scan cap ${cap}`);
  const scan=await collect(db,FieldPath,api,cap,!strict);
  await preview(db,scan);
  if(!apply){console.log('DRY RUN complete. No writes.');return;}
  const service=api.createCreatorUniquePlayers({db,APP_ID:PROJECT,FieldValue});
  const result=await applyEntries(service,scan.entries);
  console.log('APPLY complete: '+JSON.stringify(result));
}
main().catch(e=>{console.error('FAILED:',e?.code||'',e?.message||'unknown error');console.error('If APPLY began, completed transactions are retained; rerun safely after fixing the issue.');process.exitCode=1;});
