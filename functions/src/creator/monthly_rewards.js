'use strict';

// Monthly creator reward. Preserve the existing uid_month claim ledger across regions.
function createCreatorMonthlyRewards({db, APP_ID, REGION, HttpsError, Timestamp, FieldValue, onDocumentCreated, onCall, creatorFanMailVerified}) {
  const exports = {};
  const AMOUNT = 300;
  const root = db.collection('artifacts').doc(APP_ID);
  const origins = db.collection('creator_character_origins');
  const publications = db.collection('creator_character_publications');
  const worldPublications = db.collection('creator_world_publications');
  const monthOf = date => {
    const m = Object.fromEntries(new Intl.DateTimeFormat('en-US', {timeZone:'Asia/Taipei',year:'numeric',month:'2-digit'}).formatToParts(date).map(x=>[x.type,x.value]));
    return `${m.year}-${m.month}`;
  };
  const millis = value => value?.toMillis?.() ?? 0;
  const eventDate = event => event.data?.createTime?.toDate?.() ?? new Date(event.time);
  const fail = (code,msg) => {throw new HttpsError(code,msg);};
  const key = (uid,id) => `${uid}_${id}`;
  const isCharacter = (snap,uid) => snap.exists && snap.data()?.createdBy===uid && snap.data()?.isPublic!==false && snap.data()?.isDraft!==true;
  const isWorld = (snap,uid) => snap.exists && snap.data()?.createdBy===uid && snap.data()?.isPublic===true && snap.data()?.publicPlayable===true && snap.data()?.status==='public' && snap.data()?.isDraft!==true;
  const originRef = (uid,id) => origins.doc(key(uid,id));
  async function recordOrigin(uid,id,date,source) {
    if(!uid||!id||!Number.isFinite(date.getTime()))return;
    const ref=originRef(uid,id);
    await db.runTransaction(async tx=>{
      const old=await tx.get(ref);
      // A draft/private event may arrive after the publication event. Keep the earliest server event.
      if(old.exists && (!millis(old.data()?.firstSeenAt) || millis(old.data()?.firstSeenAt)<=date.getTime()))return;
      tx.set(ref,{uid,charId:id,firstSeenAt:Timestamp.fromDate(date),firstSeenMonth:monthOf(date),source});
    });
  }
  exports.creatorRewardTrackDraftBirth=onDocumentCreated({document:'draft_characters/{characterId}',region:REGION,retry:true},async event=>{
    const d=event.data?.data()||{};
    // An edit draft is not the birth of a new character.
    if(d.sourceCharacterId)return;
    await recordOrigin(String(d.createdBy||''),event.params.characterId,eventDate(event),'draft');
  });
  exports.creatorRewardTrackPrivateBirth=onDocumentCreated({document:'artifacts/{appId}/users/{userId}/private_characters/{characterId}',region:REGION,retry:true},async event=>{
    if(event.params.appId!==APP_ID)return;
    const d=event.data?.data()||{}, uid=event.params.userId;
    if(String(d.createdBy||uid)!==uid)return;
    await recordOrigin(uid,event.params.characterId,eventDate(event),'private');
  });
  exports.creatorRewardTrackPublicBirth=onDocumentCreated({document:'artifacts/{appId}/public_characters/{characterId}',region:REGION,retry:true},async event=>{
    if(event.params.appId!==APP_ID)return;
    const d=event.data?.data()||{}, uid=String(d.createdBy||''), charId=event.params.characterId;
    if(!uid||d.isPublic===false||d.isDraft===true)return;
    const date=eventDate(event), month=monthOf(date), pubRef=publications.doc(key(uid,charId)), origRef=originRef(uid,charId);
    // Preserve the original direct-publication qualification rule. Do not invent missing historic origins.
    const createdMs=millis(d.createdAt);
    const cleanNew=createdMs>0 && Math.abs(date.getTime()-createdMs)<5*60*1000;
    await db.runTransaction(async tx=>{
      const [orig,pub]=await Promise.all([tx.get(origRef),tx.get(pubRef)]);
      if(pub.exists)return;
      const birth=orig.exists?orig.data().firstSeenMonth:(cleanNew?month:null);
      if(!orig.exists&&cleanNew)tx.create(origRef,{uid,charId,firstSeenAt:Timestamp.fromDate(date),firstSeenMonth:month,source:'public'});
      tx.create(pubRef,{uid,charId,firstPublishedAt:Timestamp.fromDate(date),firstPublishedMonth:month,firstCreatedMonth:birth,eligibleAtPublication:birth===month,createdAtClient:d.createdAt??null});
    });
  });
  // Public-world projections are written by the server, not by clients. Separate ledger avoids character/world ID collision.
  exports.creatorRewardTrackPublicWorldBirth=onDocumentCreated({document:'artifacts/{appId}/public_worlds/{worldId}',region:REGION,retry:true},async event=>{
    if(event.params.appId!==APP_ID)return;
    const d=event.data?.data()||{}, uid=String(d.createdBy||''), worldId=event.params.worldId;
    if(!uid||d.isPublic!==true||d.publicPlayable!==true||d.isDraft===true||d.status!=='public')return;
    const date=eventDate(event), month=monthOf(date), ref=worldPublications.doc(key(uid,worldId));
    await db.runTransaction(async tx=>{
      const [old,world]=await Promise.all([tx.get(ref),tx.get(root.collection('worlds').doc(worldId))]);
      if(old.exists)return;
      const birth=world.createTime?.toDate?.();
      if(!world.exists||world.data()?.createdBy!==uid||!birth||birth.getTime()>date.getTime())return;
      const birthMonth=monthOf(birth);
      tx.create(ref,{uid,worldId,firstPublishedAt:Timestamp.fromDate(date),firstPublishedMonth:month,firstCreatedMonth:birthMonth,eligibleAtPublication:birthMonth===month,worldCreatedAt:world.createTime});
    });
  });
  function characterEligible(pub,orig,uid,id,month) {
    if(!pub.exists)return false;
    const p=pub.data()||{}, o=orig?.data()||{};
    if(p.uid!==uid||p.charId!==id||p.firstPublishedMonth!==month)return false;
    // Recover an origin event that arrived late; never replace a known older birth with a later one.
    if(orig?.exists){
      if(o.uid!==uid||o.charId!==id||o.firstSeenMonth!==month)return false;
      const born=millis(o.firstSeenAt), published=millis(p.firstPublishedAt);
      if(born>0&&published>0&&born<=published)return !p.firstCreatedMonth||p.firstCreatedMonth===month;
    }
    return p.eligibleAtPublication===true&&p.firstCreatedMonth===month;
  }
  function worldEligible(pub,world,uid,id,month){
    if(!pub.exists||!world.exists)return false;
    const p=pub.data()||{};
    return p.uid===uid&&p.worldId===id&&p.firstPublishedMonth===month&&p.firstCreatedMonth===month&&p.eligibleAtPublication===true&&millis(p.worldCreatedAt)>0&&millis(p.worldCreatedAt)===millis(world.createTime);
  }
  async function eligible(uid,month) {
    // Filter the month in Firestore, not after a lifetime-wide limit(500).
    const [chars,worlds]=await Promise.all([
      publications.where('uid','==',uid).where('firstPublishedMonth','==',month).get(),
      worldPublications.where('uid','==',uid).where('firstPublishedMonth','==',month).get(),
    ]);
    const items=[...chars.docs.map(pub=>({type:'character',id:pub.data().charId,pub})),...worlds.docs.map(pub=>({type:'world',id:pub.data().worldId,pub}))];
    const valid=[],seen=new Set();
    for(let i=0;i<items.length;i+=25){
      const checks=await Promise.all(items.slice(i,i+25).map(async item=>{
        const {id,type,pub}=item;
        if(typeof id!=='string'||!id||id.includes('/'))return null;
        if(type==='character'){
          const [current,orig]=await Promise.all([root.collection('public_characters').doc(id).get(),originRef(uid,id).get()]);
          return isCharacter(current,uid)&&characterEligible(pub,orig,uid,id,month)?{type,id}:null;
        }
        const [current,world]=await Promise.all([root.collection('public_worlds').doc(id).get(),root.collection('worlds').doc(id).get()]);
        return isWorld(current,uid)&&isWorld(world,uid)&&worldEligible(pub,world,uid,id,month)?{type,id}:null;
      }));
      for(const item of checks){if(item&&!seen.has(`${item.type}:${item.id}`)){seen.add(`${item.type}:${item.id}`);valid.push(item);}}
    }
    return valid;
  }
  async function authorized(request){
    const uid=request.auth?.uid;
    if(!uid)fail('unauthenticated','請先登入');
    const ref=db.collection('users').doc(uid), user=await ref.get();
    if(!user.exists||!creatorFanMailVerified(user.data()||{}))fail('permission-denied','沒有合作創作者權限');
    return {uid,ref};
  }
  async function getReward(request){
    const {uid}=await authorized(request),month=monthOf(new Date());
    const [works,claimed]=await Promise.all([eligible(uid,month),db.collection('creator_monthly_rewards').doc(key(uid,month)).get()]);
    return {month,qualifyingCount:Math.min(works.length,3),characterCount:works.filter(w=>w.type==='character').length,worldCount:works.filter(w=>w.type==='world').length,claimed:claimed.exists,reward:AMOUNT};
  }
  async function claimReward(request){
    const {uid,ref:userRef}=await authorized(request),month=monthOf(new Date());
    const rewardRef=db.collection('creator_monthly_rewards').doc(key(uid,month));
    if((await rewardRef.get()).exists)return {claimed:true,alreadyClaimed:true,month};
    const works=await eligible(uid,month);
    if(works.length<3){
      if((await rewardRef.get()).exists)return {claimed:true,alreadyClaimed:true,month};
      fail('failed-precondition','本月尚未完成 3 個新建且首次公開的作品');
    }
    const selected=works.slice(0,3);
    return db.runTransaction(async tx=>{
      const [user,reward]=await Promise.all([tx.get(userRef),tx.get(rewardRef)]);
      if(!user.exists||!creatorFanMailVerified(user.data()||{}))fail('permission-denied','合作資格已暫停或取消');
      if(reward.exists)return {claimed:true,alreadyClaimed:true,month};
      const checks=await Promise.all(selected.map(async({type,id})=>{
        if(type==='character'){
          const [current,pub,orig]=await Promise.all([tx.get(root.collection('public_characters').doc(id)),tx.get(publications.doc(key(uid,id))),tx.get(originRef(uid,id))]);
          return isCharacter(current,uid)&&characterEligible(pub,orig,uid,id,month);
        }
        const [current,world,pub]=await Promise.all([tx.get(root.collection('public_worlds').doc(id)),tx.get(root.collection('worlds').doc(id)),tx.get(worldPublications.doc(key(uid,id)))]);
        return isWorld(current,uid)&&isWorld(world,uid)&&worldEligible(pub,world,uid,id,month);
      }));
      if(checks.some(x=>!x))fail('failed-precondition','作品公開狀態或資格已變動，請重新整理');
      if(monthOf(new Date())!==month)fail('failed-precondition','月份已變動，請重新整理');
      tx.create(rewardRef,{uid,month,amount:AMOUNT,characterIds:selected.filter(w=>w.type==='character').map(w=>w.id),worldIds:selected.filter(w=>w.type==='world').map(w=>w.id),createdAt:FieldValue.serverTimestamp()});
      tx.update(userRef,{flowerPoints:FieldValue.increment(AMOUNT)});
      tx.create(userRef.collection('flower_logs').doc(`creator_monthly_reward_${month}`),{type:'creator_monthly_reward',title:`${month} 合作創作者每月創作獎勵`,amount:AMOUNT,rewardMonth:month,createdAt:FieldValue.serverTimestamp()});
      return {claimed:true,alreadyClaimed:false,month,amount:AMOUNT};
    });
  }
  // Both aliases share the same authenticated implementation and same claim ledger.
  exports.getCreatorMonthlyReward=onCall({region:REGION,timeoutSeconds:60},getReward);
  exports.getCreatorMonthlyRewardUs=onCall({region:'us-central1',timeoutSeconds:60},getReward);
  exports.claimCreatorMonthlyReward=onCall({region:REGION,timeoutSeconds:90},claimReward);
  exports.claimCreatorMonthlyRewardUs=onCall({region:'us-central1',timeoutSeconds:90},claimReward);
  return exports;
}
module.exports={createCreatorMonthlyRewards};
