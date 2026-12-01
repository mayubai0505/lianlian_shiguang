'use strict';
const crypto = require('node:crypto');
const TARGET = 15;
const REWARD = 50;
const HISTORY_LIMIT = 500;
const ms = v => v?.toMillis?.() ?? (v instanceof Date ? v.getTime() : NaN);
const id = v => typeof v === 'string' && v.length > 0 && v.length <= 1500 && !v.includes('/');
const hash = v => crypto.createHash('sha256').update(v).digest('hex');
const count = v => Number.isSafeInteger(v) ? Math.max(0, Math.min(TARGET, v)) : 0;
function bindingValid(data, creationTime) {
  const bound = ms(data.inviteBoundAt), created = Date.parse(creationTime);
  return Number.isFinite(bound) && Number.isFinite(created) && bound >= created && bound <= created + 72*3600000;
}
function eventKey(eventId, data, bound) {
  if (!data || !Number.isFinite(ms(data.createdAt)) || ms(data.createdAt) < bound ||
      data.billingType !== 'chat' || data.isRegenerate === true || data.isContinue === true ||
      data.referralEligible === false || !id(data.sessionId)) return null;
  if (data.referralEligible === true && typeof data.referralTurnKey === 'string' && data.referralTurnKey.length <= 128 && data.referralTurnKey.length > 0) return hash(data.referralTurnKey);
  if (eventId.startsWith('world_')) return null; // legacy world needs a server-owned user message check
  if (data.isRegenerate !== false || data.isContinue !== false || !id(data.messageId)) return null;
  return hash(`regular:${hash(JSON.stringify([data.sessionId,data.messageId]))}`);
}
function mergeKeys(...sets) { return [...new Set(sets.flat().filter(x=>typeof x==='string' && /^[a-f0-9]{64}$/.test(x)))].slice(0,TARGET); }
function createReferralProgress({db, auth, APP_ID, FieldValue, HttpsError, logger=console}) {
  const users = db.collection('users'), stateRef = uid => db.collection('referral_progress').doc(uid);
  const root = db.collection('artifacts').doc(APP_ID);
  const events = root.collection('chat_mode_events');
  async function verifiedKey(event, uid, bound) {
    const data = event.data();
    if (data?.userId !== uid) return null;
    const direct = eventKey(event.id, data, bound);
    if (direct || !event.id.startsWith('world_') || data.referralEligible !== undefined || data.billingType !== 'chat' || !id(data.sessionId) || !Number.isFinite(ms(data.createdAt)) || ms(data.createdAt)<bound) return direct;
    const requestId = event.id.slice(6);
    if (!id(requestId)) return null;
    const room = root.collection('world_chat_sessions').doc(data.sessionId);
    const [r, p, a] = await Promise.all([room.get(),room.collection('messages').doc(requestId).get(),room.collection('messages').doc(`ai_${requestId}`).get()]);
    if (r.data()?.userId !== uid || p.data()?.sender !== 'user' || p.data()?.billingType !== 'chat' || a.data()?.sender !== 'ai') return null;
    return hash(`world:${hash(JSON.stringify([data.sessionId,requestId]))}`);
  }
  async function sync(uid, freshEvent=null, reconcile=false) {
    if (!id(uid)) throw new HttpsError('invalid-argument','玩家資料異常');
    const ref=users.doc(uid), progress=stateRef(uid);
    const initial=await ref.get(), data=initial.data() || {};
    if (!initial.exists || !id(data.invitedBy) || data.invitedBy===uid || data.referralRewardClaimed===true) return {success:true,rewardGranted:false,rewardAmount:REWARD,progress:count(data.totalChatMessages),claimed:data.referralRewardClaimed===true};
    const state=(await progress.get()).data() || {};
    if (state.claimed===true) return {success:true,rewardGranted:false,rewardAmount:REWARD,progress:TARGET,claimed:true};
    const bound=ms(data.inviteBoundAt);
    if (!Number.isFinite(bound)) return {success:true,rewardGranted:false,rewardAmount:REWARD,needsReview:true};
    // Auth creation time is not a client-writable profile property.
    const account=await auth.getUser(uid);
    if (!bindingValid(data,account.metadata.creationTime)) return {success:true,rewardGranted:false,rewardAmount:REWARD,needsReview:true};
    if (state.inviterUid && (state.inviterUid!==data.invitedBy || state.boundMs!==bound)) return {success:true,rewardGranted:false,rewardAmount:REWARD,needsReview:true};
    let found=[];
    if (freshEvent) { const k=await verifiedKey(freshEvent,uid,bound); if(k)found.push(k); }
    let truncated=false;
    if (!state.initialized || reconcile) {
      const hist=await events.where('userId','==',uid).limit(HISTORY_LIMIT+1).get();
      truncated=hist.size>HISTORY_LIMIT;
      // Sequential batches bound the legacy world lookups; stop as soon as 15 distinct turns are proven.
      for(let i=0;i<Math.min(hist.docs.length,HISTORY_LIMIT) && mergeKeys(state.keys||[],found).length<TARGET;i+=12) {
        const keys=await Promise.all(hist.docs.slice(i,Math.min(i+12,HISTORY_LIMIT)).map(e=>verifiedKey(e,uid,bound)));
        found.push(...keys.filter(Boolean));
      }
    }
    const inviter=users.doc(data.invitedBy);
    const newLog=ref.collection('flower_logs').doc('referral_newbie_reward');
    const inviterLog=inviter.collection('flower_logs').doc(`referral_inviter_${uid}`);
    return db.runTransaction(async tx=>{
      const [u,s,inv,nlog,ilog]=await Promise.all([tx.get(ref),tx.get(progress),tx.get(inviter),tx.get(newLog),tx.get(inviterLog)]);
      const live=u.data()||{}, prev=s.data()||{};
      if(!u.exists || live.invitedBy!==data.invitedBy || ms(live.inviteBoundAt)!==bound || (prev.inviterUid && (prev.inviterUid!==data.invitedBy || prev.boundMs!==bound))) return {success:true,rewardGranted:false,rewardAmount:REWARD,needsReview:true};
      if(live.referralRewardClaimed===true || prev.claimed===true || nlog.exists || ilog.exists) {
        // A prior or ambiguous legacy payout must never be issued a second time.
        return {success:true,rewardGranted:false,rewardAmount:REWARD,claimed:live.referralRewardClaimed===true || prev.claimed===true,needsReview:!live.referralRewardClaimed&&!prev.claimed};
      }
      const keys=mergeKeys(prev.keys||[],found), verified=keys.length;
      const legacy=prev.initialized ? count(prev.legacyMessages) : count(live.totalChatMessages);
      const needsReview=verified<legacy || (truncated && verified<TARGET);
      const grant=verified>=TARGET && inv.exists;
      tx.set(progress,{uid,inviterUid:data.invitedBy,boundMs:bound,keys,initialized:true,legacyMessages:legacy,verifiedMessages:verified,needsReview:needsReview||(!inv.exists),claimed:grant,updatedAt:FieldValue.serverTimestamp()},{merge:true});
      // The original legacy count is retained for manual review, not trusted for money.
      tx.update(ref,{totalChatMessages:verified,referralLegacyMessages:legacy,referralProgressNeedsReview:needsReview||(!inv.exists),...(grant?{referralRewardClaimed:true,referralRewardClaimedAt:FieldValue.serverTimestamp(),flowerPoints:FieldValue.increment(REWARD)}:{})});
      if(grant){
        tx.update(inviter,{flowerPoints:FieldValue.increment(REWARD),successfulReferralCount:FieldValue.increment(1)});
        tx.create(newLog,{title:'星之邀約・新人獎勵',amount:REWARD,type:'referral_newbie',inviterUid:data.invitedBy,createdAt:FieldValue.serverTimestamp()});
        tx.create(inviterLog,{title:'星之邀約・邀請成功',amount:REWARD,type:'referral_inviter',newcomerUid:uid,createdAt:FieldValue.serverTimestamp()});
      }
      return {success:true,rewardGranted:grant,rewardAmount:REWARD,progress:verified,claimed:grant,needsReview:needsReview||!inv.exists};
    });
  }
  async function onEvent(event){
    const snap=event.data,d=snap?.data();
    if(event.params.appId!==APP_ID || !d || !id(d.userId) || d.billingType!=='chat' || d.isContinue===true || d.isRegenerate===true || d.referralEligible===false) return;
    const result=await sync(d.userId,snap);
    if(result.rewardGranted || result.needsReview) logger.info('REFERRAL_PROGRESS',{uid:d.userId,progress:result.progress??null,granted:result.rewardGranted,needsReview:!!result.needsReview});
  }
  return {sync,onEvent};
}
module.exports={createReferralProgress,bindingValid,eventKey,mergeKeys};
