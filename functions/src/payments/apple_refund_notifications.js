'use strict';
const crypto = require('node:crypto');
const {productInfo} = require('./google_play');
// Verified App Store Server Notifications V2 only. Never trust a decoded but
// unsigned payload; no balance mutation or entitlement clawback here.
async function recordAppleRefund({db, FieldValue, transaction, notificationType}) {
  const v=transaction;
  if (!['REFUND','REVOKE'].includes(notificationType) || !v || !productInfo(v.productId) ||
      !/^\d+$/.test(String(v.transactionId)) || !['Production','Sandbox'].includes(v.environment) ||
      v.revocationDate == null) return false;
  const id=String(v.transactionId), key=crypto.createHash('sha256').update(`${v.environment}:${id}`).digest('hex');
  const receipt=db.collection('apple_iap_receipts').doc(key);
  const review=db.collection('iap_payment_review').doc(`refund_apple_${key}`);
  await db.runTransaction(async tx=>{
    const [r,q]=await Promise.all([tx.get(receipt),tx.get(review)]);
    if(q.exists)return;
    const row=r.data()||{};
    if(r.exists && row.productId!==v.productId)throw Error('receipt product mismatch');
    tx.create(review,{provider:'apple_iap',reason:'verified_server_refund',status:'pending',uid:row.uid||null,
      productId:v.productId,transactionId:id,environment:v.environment,points:row.points||0,
      membershipGrant:row.membershipGrant||null,revocationDate:v.revocationDate,
      createdAt:FieldValue.serverTimestamp()});
  });
  return true;
}
function createAppleRefundNotificationFunction({onRequest,db,FieldValue}) {
  const {SignedDataVerifier,Environment}=require('@apple/app-store-server-library');
  const root=require('node:fs').readFileSync(require('node:path').join(__dirname,'certs','AppleRootCA-G3.cer'));
  const bundleId='com.yubaimo.lianlianshiguang.mac';
  const verifiers=[Environment.PRODUCTION,Environment.SANDBOX].map(env=>new SignedDataVerifier([root],true,env,bundleId,env===Environment.PRODUCTION?6773677178:undefined));
  return onRequest({region:'asia-east1',timeoutSeconds:60,maxInstances:2},async(req,res)=>{
    if(req.method!=='POST')return res.status(405).send('method not allowed');
    const signed=req.body?.signedPayload;
    if(typeof signed!=='string'||signed.length>200000||signed.split('.').length!==3)return res.status(400).send('invalid payload');
    let decoded,transaction;
    for(const verifier of verifiers){
      try {
        const notification=await verifier.verifyAndDecodeNotification(signed);
        if(!['REFUND','REVOKE'].includes(notification.notificationType))return res.status(200).send('ignored');
        const txJws=notification.data?.signedTransactionInfo;
        if(typeof txJws!=='string')continue;
        const verified=await verifier.verifyAndDecodeTransaction(txJws);
        decoded=notification;transaction=verified;break;
      } catch (_) { /* try other verified environment */ }
    }
    if(!decoded||!transaction)return res.status(400).send('verification failed');
    try {await recordAppleRefund({db,FieldValue,transaction,notificationType:decoded.notificationType});return res.status(200).send('ok');}
    catch (_) {return res.status(503).send('retry');}
  });
}
module.exports={createAppleRefundNotificationFunction,recordAppleRefund};
