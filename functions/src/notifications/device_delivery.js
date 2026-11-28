'use strict';
const {filterOwnedTokens,validToken} = require('./push_device_binding');
function createDeviceDelivery({db,getMessaging,FieldValue}) {
  async function getUserFcmTokens(userId) {
    if (!userId) return [];
    const userRef=db.collection('users').doc(userId);
    const snap=await userRef.collection('fcmTokens').get();
    let tokens=snap.docs.map(d=>d.data()?.token || d.id).filter(validToken);
    if (!tokens.length) {
      const user=await userRef.get();
      const token=user.data()?.fcmToken;
      if (validToken(token)) tokens=[token];
    }
    return filterOwnedTokens(db,userId,tokens);
  }
  async function clearInvalid(userId,token) {
    const user=db.collection('users').doc(userId);
    const device=user.collection('fcmTokens').doc(token);
    await db.runTransaction(async tx=>{
      const [u,d]=await Promise.all([tx.get(user),tx.get(device)]);
      // Never delete another account's registration. Never revive retired tokens.
      if (d.exists && (d.data()?.token || d.id) === token) tx.delete(device);
      if (u.exists && u.data()?.fcmToken===token) tx.update(user,{fcmToken:FieldValue.delete(),fcmTokenUpdatedAt:FieldValue.delete()});
      // An invalid registration is already invalid at FCM. Keep its ownership
      // registry entry to prevent stale account mappings from being used.
    });
  }
  async function sendToUserDevices(userId,messageBase) {
    const tokens=await getUserFcmTokens(userId);
    let successCount=0,failureCount=0,tokenCount=0;
    for(let i=0;i<tokens.length;i+=500){
      // Recheck just before sending to reduce the logout/dispatch race.
      const group=await filterOwnedTokens(db,userId,tokens.slice(i,i+500));
      if(!group.length)continue;
      const result=await getMessaging().sendEachForMulticast({tokens:group,
        notification:messageBase.notification,
        data:{...(messageBase.data||{}),recipientUid:String(userId)},
        android:messageBase.android,apns:messageBase.apns});
      tokenCount+=group.length;successCount+=result.successCount;failureCount+=result.failureCount;
      await Promise.all(result.responses.map((r,j)=>{
        const code=r.error?.code;
        if(!r.success && ['messaging/registration-token-not-registered','messaging/invalid-registration-token'].includes(code))
          return clearInvalid(userId,group[j]).catch(()=>{});
        return Promise.resolve();
      }));
    }
    return {successCount,failureCount,tokenCount};
  }
  return {getUserFcmTokens,sendToUserDevices};
}
module.exports={createDeviceDelivery};
