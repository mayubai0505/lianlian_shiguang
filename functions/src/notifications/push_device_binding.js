'use strict';
const {createHash} = require('node:crypto');
const tokenKey = token => createHash('sha256').update(token).digest('hex');
const ownerRef = (db,token) => db.collection('push_device_owners').doc(tokenKey(token));
const validToken = token => typeof token === 'string' && token.length > 20 && token.length <= 2048 && !/[\/\s\x00-\x1f]/u.test(token);

// Registry is server-only. A registered token cannot be claimed by a second
// account: the client must obtain a fresh FCM token on account switch.
function createPushDeviceBindingHandler({db,FieldValue,HttpsError}) {
  return async request => {
    const uid = request.auth?.uid;
    if (!uid) throw new HttpsError('unauthenticated','Sign in required');
    const {action,token,platform} = request.data || {};
    if (!validToken(token) || !['bind','release'].includes(action) ||
        (action === 'bind' && !['android','iOS','macOS'].includes(platform))) {
      throw new HttpsError('invalid-argument','Invalid push binding');
    }
    const user = db.collection('users').doc(uid);
    const device = user.collection('fcmTokens').doc(token);
    const owner = ownerRef(db,token);
    return db.runTransaction(async tx => {
      const [o,u,d] = await Promise.all([tx.get(owner),tx.get(user),tx.get(device)]);
      const existing = o.data() || {};
      if (action === 'release') {
        // Cannot revoke another account's registered token. Removing own stale
        // mapping is safe, and never affects other devices under this account.
        if (d.exists) tx.delete(device);
        if (u.exists && u.data()?.fcmToken === token) tx.update(user,{fcmToken:FieldValue.delete(),fcmTokenUpdatedAt:FieldValue.delete()});
        if (existing.uid === uid || (!o.exists && (d.exists || u.data()?.fcmToken === token))) {
          tx.set(owner,{uid,active:false,updatedAt:FieldValue.serverTimestamp()});
        }
        return {ok:true};
      }
      if (!u.exists || u.data()?.accountDeleteRequested === true) throw new HttpsError('failed-precondition','Account unavailable');
      if (o.exists && (existing.uid !== uid || existing.active !== true)) {
        throw new HttpsError('failed-precondition','PUSH_TOKEN_ROTATION_REQUIRED');
      }
      tx.set(owner,{uid,active:true,updatedAt:FieldValue.serverTimestamp()});
      tx.set(device,{token,platform,updatedAt:FieldValue.serverTimestamp()},{merge:true});
      // Do not publish new tokens in the publicly readable users document.
      if (u.data()?.fcmToken === token) tx.update(user,{fcmToken:FieldValue.delete(),fcmTokenUpdatedAt:FieldValue.delete()});
      return {ok:true};
    });
  };
}
async function filterOwnedTokens(db,uid,tokens) {
  const unique = [...new Set(tokens.filter(validToken))];
  const allowed=[];
  for(let i=0;i<unique.length;i+=100) {
    const group=unique.slice(i,i+100);
    const owners=await db.getAll(...group.map(token=>ownerRef(db,token)));
    group.forEach((token,j)=>{
      const o=owners[j];
      // Compatibility for not-yet-upgraded clients. A registered or retired
      // token is never sent to another account, including legacy fallback.
      if (!o.exists || (o.data()?.uid === uid && o.data()?.active === true)) allowed.push(token);
    });
  }
  return allowed;
}
module.exports={createPushDeviceBindingHandler,filterOwnedTokens,validToken,ownerRef};
