'use strict';
const {monthlyV2Active} = require('../payments/purchase_benefits');
const {readPreviewFlags} = require('../payments/monthly_preview');
// Reuse the existing ownedEventItems inventory and public shop catalog.
const APP_ID = 'lianlianshiguang';
const MONTHLY_ID = 'collectible_gift_monthly_v1';
const ID = /^[A-Za-z0-9_-]{1,120}$/;
const safeId = id => ID.test(id) && !['__proto__','prototype','constructor'].includes(id) && !/^__.*__$/.test(id);
const MAIL_ID = /^collectible_gift_[A-Za-z0-9_-]{1,120}$/;
const TYPES = new Set(['avatar_frame','sticker','stickers','background','chat_background','scene_background']);
const root = (db, appId=APP_ID) => db.collection('artifacts').doc(appId);
const active = (user, now) => {
  const raw = user?.monthlySubEndDate;
  const date = raw?.toDate?.() || new Date(raw || 0);
  return Number.isFinite(date.getTime()) && date > now && user?.accountDeleteRequested !== true;
};
function validRefs(refs) {
  return Array.isArray(refs) && refs.length > 0 && refs.length <= 12 && refs.every(r =>
    r && typeof r.eventId === 'string' && safeId(r.eventId) && typeof r.itemId === 'string' && safeId(r.itemId)) &&
    new Set(refs.map(r => `${r.eventId}/${r.itemId}`)).size === refs.length;
}
function clean(value, max=500) { return typeof value === 'string' ? value.trim().slice(0,max) : ''; }
function itemFromCatalog(ref, data) {
  const itemType = data?.itemType;
  const name = clean(data?.name,120), imageUrl = clean(data?.imageUrl,4000);
  if (!TYPES.has(itemType) || !name || !/^https:\/\/[^\s]+$/i.test(imageUrl)) return null;
  return {eventId:ref.eventId,itemId:ref.itemId,itemType,name,imageUrl,
    description:clean(data.description,1000),count:1,
    ...(['sticker','stickers'].includes(itemType) ? {
      stickerName:clean(data.stickerName,120)||name,
      visualTags:Array.isArray(data.visualTags)?data.visualTags.filter(t=>typeof t==='string').slice(0,20).map(t=>clean(t,80)):[],
      baseEmotion:clean(data.baseEmotion,120),visualDescription:clean(data.visualDescription,1000),
      analysisSource:clean(data.analysisSource,80)||'manual',
    }:{})};
}
async function catalogItems(db, refs, tx, appId=APP_ID) {
  if (!validRefs(refs)) return null;
  const docs=await Promise.all(refs.map(r=> {
    const ref=root(db,appId).collection('events').doc(r.eventId).collection('shop_items').doc(r.itemId);
    return tx ? tx.get(ref) : ref.get();
  }));
  const items=docs.map((s,i)=>s.exists?itemFromCatalog(refs[i],s.data()):null);
  return items.every(Boolean)?items:null;
}
function giftMail({items,title,body,fromId,FieldValue}) {
  return {type:'collectible_gift',rewardType:'collectible_gift',title,body,attachments:items,
    fromId,fromName:'戀戀拾光管理團隊',claimed:false,isRead:false,createdAt:FieldValue.serverTimestamp()};
}
// Must be called before ANY transaction writes. Return a write plan; missing or
// incomplete artwork never prevents a paid order from being fulfilled.
async function prepareMonthlyGift({db,tx,userRef,user,FieldValue,purchased=false,now=new Date(),appId=APP_ID,preview=false}) {
  if (!monthlyV2Active(now,preview)) return ()=>{};
  const eligibility=root(db,appId).collection('monthly_gift_eligibility').doc(userRef.id);
  const state=await tx.get(eligibility);
  if (state.data()?.issued===true || user?.accountDeleteRequested===true) return ()=>{};
  if (!purchased && !state.exists && !active(user,now)) return ()=>{};
  const config=await tx.get(root(db,appId).collection('monthly_gift_config').doc('v1'));
  const data=config.data()||{};
  const items=(data.enabled===true || (preview && config.exists)) ? await catalogItems(db,data.items,tx,appId) : null;
  // Require at least one frame, one sticker and one background for this edition.
  const ready=items && items.some(i=>i.itemType==='avatar_frame') &&
    items.some(i=>['sticker','stickers'].includes(i.itemType)) &&
    items.some(i=>['background','chat_background','scene_background'].includes(i.itemType));
  return ()=>{
    if (!state.exists || ready) tx.set(eligibility,{eligible:true,issued:!!ready,updatedAt:FieldValue.serverTimestamp()},{merge:true});
    if (ready) tx.create(userRef.collection('mailbox').doc(MONTHLY_ID),giftMail({items,
      title:clean(data.title,100)||'拾光月契・專屬禮物',body:clean(data.body,3000)||'感謝你與我們締結月契，請收下這份專屬收藏。',
      fromId:'system',FieldValue}));
  };
}
async function syncMonthlyGift({db,uid,FieldValue,appId=APP_ID}) {
  const userRef=db.collection('users').doc(uid);
  await db.runTransaction(async tx=>{
    const s=await tx.get(userRef); if(!s.exists)return;
    const now=new Date();
    const preview=(await readPreviewFlags({db,uid,tx,now})).monthly;
    const apply=await prepareMonthlyGift({db,tx,userRef,user:s.data(),FieldValue,appId,now,preview}); apply();
  });
}
async function claimGift({db,uid,mailId,FieldValue,HttpsError,appId=APP_ID}) {
  if(!MAIL_ID.test(mailId))throw new HttpsError('invalid-argument','無效信件');
  const userRef=db.collection('users').doc(uid), mailRef=userRef.collection('mailbox').doc(mailId);
  return db.runTransaction(async tx=>{
    const [u,m]=await Promise.all([tx.get(userRef),tx.get(mailRef)]);
    if(!u.exists||!m.exists||m.data().type!=='collectible_gift')throw new HttpsError('not-found','找不到禮物信件');
    if(u.data().accountDeleteRequested===true)throw new HttpsError('failed-precondition','帳號暫停使用');
    if (mailId === MONTHLY_ID && !monthlyV2Active() && !(await readPreviewFlags({db,uid,tx})).monthly) {
      throw new HttpsError('failed-precondition','新版月卡尚未生效');
    }
    const data=m.data();
    if(data.claimed===true)return {success:true,alreadyClaimed:true,rewardType:'collectible_gift'};
    const items=data.attachments;
    if(!validRefs(items)||items.some(i=>!itemFromCatalog(i,i)))throw new HttpsError('failed-precondition','禮物資料異常');
    const eventIds=[...new Set(items.map(i=>i.eventId))];
    const refs=eventIds.map(id=>root(db,appId).collection('event_progress').doc(uid).collection('events').doc(id));
    const snaps=await Promise.all(refs.map(r=>tx.get(r)));
    for(let k=0;k<eventIds.length;k++) {
      const old=snaps[k].data()?.ownedEventItems||{};
      const additions={};
      for(const item of items.filter(i=>i.eventId===eventIds[k])) {
        if(Object.prototype.hasOwnProperty.call(old,item.itemId))continue;
        additions[item.itemId]={...itemFromCatalog(item,item),acquiredAt:FieldValue.serverTimestamp()};
      }
      if(Object.keys(additions).length)tx.set(refs[k],{ownedEventItems:additions,updatedAt:FieldValue.serverTimestamp()},{merge:true});
    }
    tx.update(mailRef,{claimed:true,claimedAt:FieldValue.serverTimestamp(),isRead:true});
    return {success:true,rewardType:'collectible_gift',rewardAmount:0};
  });
}
module.exports={validRefs,catalogItems,giftMail,prepareMonthlyGift,syncMonthlyGift,claimGift};
