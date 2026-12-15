'use strict';
const crypto = require('node:crypto');
const validId = v => typeof v === 'string' && v.length > 0 && v.length <= 512 && !v.includes('/') && v !== '.' && v !== '..' && !/^__.*__$/.test(v);
const eligible = (eventId,d) => !!d && typeof eventId === 'string' && !eventId.startsWith('world_') && !d.worldId && validId(d.userId) && validId(d.characterId) && d.billingType === 'chat' && d.isRegenerate === false && d.isContinue === false && d.referralEligible === true;
const publicCharacter = d => !!d && validId(d.createdBy) && d.isPublic !== false && d.isDraft !== true && d.status !== 'draft';
const markerId = (characterId,uid) => crypto.createHash('sha256').update(JSON.stringify([characterId,uid])).digest('hex');
const verified = d => d?.creatorStatus === 'approved' && d?.creatorVerified === true && d?.creatorDashboardEnabled === true;
function createCreatorUniquePlayers({db,APP_ID,FieldValue,HttpsError}) {
 const root = db.collection('artifacts').doc(APP_ID);
 const stats = root.collection('creator_unique_stats_v1');
 const chars = root.collection('public_characters');
 async function record(eventId,d) {
  if(!eligible(eventId,d)) return false;
  const character = chars.doc(d.characterId), stat = stats.doc(d.characterId);
  const marker = stat.collection('players').doc(markerId(d.characterId,d.userId));
  if ((await marker.get()).exists) return false;
  return db.runTransaction(async tx => {
   const [c,m] = await Promise.all([tx.get(character),tx.get(marker)]);
   if(!c.exists || !publicCharacter(c.data()) || c.data().createdBy===d.userId || m.exists) return false;
   tx.create(marker,{firstRecordedAt:FieldValue.serverTimestamp()});
   tx.set(stat,{uniquePlayerCount:FieldValue.increment(1),updatedAt:FieldValue.serverTimestamp()},{merge:true});
   return true;
  });
 }
 async function onEvent(event) {
  if(event.params.appId!==APP_ID || !event.data) return;
  await record(event.params.eventId,event.data.data());
 }
 async function getCounts(request) {
  const uid=request.auth?.uid;
  if(!validId(uid)) throw new HttpsError('unauthenticated','請先登入');
  const ids=request.data?.characterIds;
  if(!Array.isArray(ids)||ids.length>50||!ids.every(validId)) throw new HttpsError('invalid-argument','角色清單無效');
  const unique=[...new Set(ids)];
  return db.runTransaction(async tx => {
   const user=await tx.get(db.collection('users').doc(uid));
   if(!user.exists || !verified(user.data())) throw new HttpsError('permission-denied','沒有創作數據查看權限');
   const owned=await Promise.all(unique.map(id=>tx.get(chars.doc(id))));
   if(owned.some(c=>!c.exists||!publicCharacter(c.data())||c.data().createdBy!==uid)) throw new HttpsError('permission-denied','只能查看自己的公開角色');
   const documents=await Promise.all(unique.map(id=>tx.get(stats.doc(id))));
   const counts=Object.create(null);
   unique.forEach((id,i)=>{const n=documents[i].data()?.uniquePlayerCount; if(n!==undefined&&(!Number.isSafeInteger(n)||n<0)) throw new HttpsError('internal','遊玩人數統計異常'); counts[id]=n??0;});
   return {counts,scope:'since_tracking_v1'};
  });
 }
 return {record,onEvent,getCounts};
}
module.exports={createCreatorUniquePlayers,eligible,publicCharacter,markerId,verified};
