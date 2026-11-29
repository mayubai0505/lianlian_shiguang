'use strict';
const {monthlyV2Active} = require('./purchase_benefits');
// Admin-managed allowlist. Only the authenticated UID is read. No client-supplied date or UID.
function previewFlags(data, now = Date.now()) {
  const enabled = !monthlyV2Active(now) && data?.enabled === true;
  const monthly = enabled && data.monthlyV2Preview === true;
  return {monthly, firstPurchase: enabled && data.firstPurchasePreview === true};
}
async function readPreviewFlags({db, uid, tx, now = Date.now()}) {
  if (!uid || monthlyV2Active(now)) return {monthly:false, firstPurchase:false};
  const ref = db.collection('iap_sandbox_testers').doc(uid);
  const snap = tx ? await tx.get(ref) : await ref.get();
  return previewFlags(snap.exists ? snap.data() : null, now);
}
function createMonthlyPreviewHandler({db,HttpsError}) {
  return async request => {
    const uid = request.auth?.uid;
    if (!uid) throw new HttpsError('unauthenticated','請先登入');
    return readPreviewFlags({db,uid});
  };
}
module.exports = {previewFlags,readPreviewFlags,createMonthlyPreviewHandler};
