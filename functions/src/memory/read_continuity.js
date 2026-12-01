'use strict';
const crypto = require('crypto');
const CRITICAL_FACT_KEYS = ['relationship.status', 'worldline.pregnancy_status', 'worldline.identity'];
async function readMemorySafely(label, read, fallback) {
  try { return await read(); }
  catch(error) { console.warn('MEMORY_READ_PARTIAL', {stage: label, code: error?.code || error?.name || 'unknown'}); return fallback; }
}
async function readCriticalSessionFacts({db, memoriesRef, profileId}) {
  const refs = CRITICAL_FACT_KEYS.map(key => memoriesRef.doc('fact_' + crypto.createHash('sha256').update(JSON.stringify([profileId, key])).digest('hex').slice(0,40)));
  let snapshots;
  try { snapshots = await db.getAll(...refs); }
  catch(error) {
    const results = await Promise.allSettled(refs.map(ref => ref.get()));
    snapshots = results.filter(r => r.status === 'fulfilled').map(r => r.value);
    if (!snapshots.length) throw error;
  }
  const docs = snapshots.filter(doc => {
    const data = doc.data() || {};
    return doc.exists && data.active !== false && String(data.playerProfileId || '').trim() === profileId && CRITICAL_FACT_KEYS.includes(data.factKey);
  });
  return {docs, forEach(fn) {docs.forEach(fn);}};
}
module.exports = {readMemorySafely, readCriticalSessionFacts};
