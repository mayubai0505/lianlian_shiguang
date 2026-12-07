'use strict';
const crypto = require('node:crypto');
const DAY = 86400000;
const WEEK = 7 * DAY;
const OFFSET = 8 * 3600000;
const EPOCH = Date.UTC(2020, 0, 6) - OFFSET;
const TTL = 60000;
const LIMIT = 5;
// Operator-reported legacy roster, observed both 2026-11-30 and 2026-12-07.
// Seed only once, on creation of the new state; never identify by display name
// if more than one document matches.
const LEGACY_WEEK = 361;
const LEGACY_NAMES = ['小鯰', '言之微', '𝓧𝓲𝓷৲凝', '瑤妍', '月什🌙'];
const weekNumber = ms => Math.floor((ms - EPOCH) / WEEK);
const weekEnd = week => EPOCH + (week + 1) * WEEK;
const str = x => typeof x === 'string' ? x.trim() : '';
const safeUid = uid => /^[A-Za-z0-9_-]{1,128}$/.test(uid);
function validBanner(id, data) {
  if (!data || !safeUid(id) || str(data.creatorId) !== id || data.enabled !== true || data.banned === true) return false;
  if (str(data.rejectedImageHash) && str(data.imageHash) === str(data.rejectedImageHash)) return false;
  try { return ['https:', 'http:'].includes(new URL(str(data.bannerImageUrl)).protocol); } catch (_) { return false; }
}
function candidate(id, data, user) {
  if (!validBanner(id, data) || !user || user.creatorStatus !== 'approved' || user.creatorVerified !== true || user.creatorDashboardEnabled !== true) return null;
  return {creatorId:id, creatorName:str(user.nickname) || str(data.creatorName), bannerImageUrl:str(data.bannerImageUrl), legacyName:str(data.creatorName)};
}
function publicEntry(p) { return {creatorId:p.creatorId, creatorName:p.creatorName, bannerImageUrl:p.bannerImageUrl}; }
function initialHistory(candidates, week) {
  const history = new Map();
  if (week < LEGACY_WEEK) return history;
  const seedWeek = week === LEGACY_WEEK ? LEGACY_WEEK - 1 : LEGACY_WEEK;
  for (const name of LEGACY_NAMES) {
    const matches = candidates.filter(p => p.creatorName === name || p.legacyName === name);
    if (matches.length === 1) history.set(matches[0].creatorId, seedWeek);
  }
  return history;
}
function plan({candidates, previous, week, now, salt}) {
  const byId = new Map(candidates.map(p => [p.creatorId,p]));
  const history = previous ? new Map(Object.entries(previous.lastById || {}).filter(([id,w])=>safeUid(id)&&Number.isInteger(w))) : initialHistory(candidates,week);
  const sameWeek = previous?.week === week;
  const selected = [];
  // Keep valid current-week slots fixed; refresh names/images, not the draw.
  if (sameWeek) for (const entry of previous.entries || []) {
    if (selected.length < LIMIT && byId.has(entry.creatorId) && !selected.includes(entry.creatorId)) selected.push(entry.creatorId);
  }
  const rank = id => crypto.createHash('sha256').update(`${salt}:${week}:${id}`).digest('hex');
  const last = id => history.get(id) ?? -Infinity;
  const remaining = [...byId.keys()].filter(id=>!selected.includes(id));
  remaining.sort((a,b)=> {
    const x = last(a), y = last(b);
    // Never selected, oldest selection, then deterministic random tie-break.
    // Last week and current week naturally fall to the end; fill if needed.
    return x === y ? rank(a).localeCompare(rank(b)) || a.localeCompare(b) : x < y ? -1 : 1;
  });
  selected.push(...remaining.slice(0,LIMIT-selected.length));
  for (const id of selected) history.set(id,week);
  return {schemaVersion:1,week,validUntilMs:weekEnd(week), checkedAtMs:now, salt,
    entries:selected.map(id=>publicEntry(byId.get(id))), lastById:Object.fromEntries(history)};
}
function fresh(state, now) {
  return state?.schemaVersion === 1 && state.week === weekNumber(now) && Number.isFinite(state.checkedAtMs) && now >= state.checkedAtMs && now-state.checkedAtMs < TTL && Array.isArray(state.entries);
}
function response(state) { return {week:state.week,validUntilMs:state.validUntilMs,entries:state.entries}; }
function createWeeklyPromotionService({db,appId, clock=Date.now, randomSalt=()=>crypto.randomBytes(16).toString('hex')}) {
  const stateRef = db.collection('_creator_promotion_internal').doc(appId);
  const banners = db.collection('artifacts').doc(appId).collection('creator_promo_banners');
  async function refresh() {
    const snap = await stateRef.get();
    const cached = snap.exists ? snap.data() : null;
    if (fresh(cached,clock())) return response(cached);
    return db.runTransaction(async tx => {
      const stateSnap = await tx.get(stateRef);
      const previous = stateSnap.exists ? stateSnap.data() : null;
      const now = clock(), week = weekNumber(now);
      if (fresh(previous,now)) return response(previous);
      if (previous && previous.schemaVersion !== 1) throw new Error('Unknown creator promotion state schema');
      if (previous && previous.week > week) throw new Error('Creator promotion clock moved backwards');
      const all = await tx.get(banners);
      const valid = all.docs.filter(doc=>validBanner(doc.id,doc.data()));
      const users = valid.length ? await tx.getAll(...valid.map(doc=>db.collection('users').doc(doc.id))) : [];
      const candidates = valid.map((doc,i)=>candidate(doc.id,doc.data(),users[i].exists ? users[i].data() : null)).filter(Boolean);
      const state = plan({candidates,previous,week,now,salt:previous?.salt || randomSalt()});
      tx.set(stateRef,state);
      return response(state);
    });
  }
  return {refresh};
}
module.exports = {weekNumber,weekEnd,validBanner,candidate,initialHistory,plan,fresh,createWeeklyPromotionService,LEGACY_NAMES};
