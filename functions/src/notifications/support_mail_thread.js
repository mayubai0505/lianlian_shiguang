'use strict';
// Server-only collections: do not add client read/write rules for these paths.
function createSupportMailThreadHandlers({db, FieldValue, HttpsError, requireAdmin, adminUids, sendToUserDevices, logger}) {
  const fail = (code, message) => { throw new HttpsError(code, message); };
  const uidOf = request => request.auth?.uid || fail('unauthenticated', 'Sign in first');
  const id = (v) => typeof v === 'string' && /^[A-Za-z0-9_-]{1,160}$/.test(v) ? v : fail('invalid-argument', 'Invalid identifier');
  const owner = data => String(data.reporterId ?? data.userId ?? data.createdBy ?? '').trim();
  const dateMs = value => typeof value?.toMillis === 'function' ? value.toMillis() : null;
  const mayReply = (data, uid) => data.type === 'feedback' && data.reporterId === uid && data.status !== 'rejected';
  const reportRef = reportId => db.collection('reports').doc(reportId);
  const threadRef = reportId => db.collection('support_mail_threads').doc(reportId);
  function legacy(data) {
    const body = typeof data.adminReply === 'string' ? data.adminReply.trim() : '';
    const amount = Number.isSafeInteger(data.compensationFlowerPoints) && data.compensationFlowerPoints > 0 ? data.compensationFlowerPoints : 0;
    return body ? {role:'admin', body, amount, createdAtMs:dateMs(data.resolvedAt ?? data.adminUpdatedAt), seq:0} : null;
  }
  async function markAll(request) {
    const uid = uidOf(request);
    if (request.data?.expectedUid !== uid) fail('permission-denied','Account changed');
    // Snapshot at start: mail arriving after the query remains unread.
    const unread = await db.collection('users').doc(uid).collection('mailbox').where('isRead','==',false).get();
    let updated = 0;
    // Independent document writes: deletion during the operation does not abort other mails.
    const writer = db.bulkWriter();
    const jobs = unread.docs.map(doc => (doc.updateTime
      ? writer.update(doc.ref,{isRead:true},{lastUpdateTime:doc.updateTime})
      : writer.update(doc.ref,{isRead:true})).then(() => {updated++;}, err => {
      // A reply may update the same document while read-all is running.
      // Never acknowledge a newer version that wasn't in the read snapshot.
      if (![5,9,'not-found','failed-precondition'].includes(err.code)) throw err;
    }));
    const settled = Promise.allSettled(jobs);
    await writer.close();
    if ((await settled).some(r=>r.status==='rejected')) fail('unavailable','Some mail could not be updated; retry safely');
    return {success:true, updated};
  }
  async function getThread(request) {
    const uid = uidOf(request), reportId = id(request.data?.reportId);
    const isAdmin = request.data?.admin === true;
    if (isAdmin) requireAdmin(request);
    const snap = await reportRef(reportId).get();
    if (!snap.exists) fail('not-found','Case not found');
    const data = snap.data();
    if (!isAdmin && data.reporterId !== uid) fail('permission-denied','Not your case');
    const tr = threadRef(reportId);
    const meta = await tr.get();
    if (meta.exists && meta.data().ownerUid !== owner(data)) fail('failed-precondition','Case identity changed');
    const messages = await tr.collection('messages').orderBy('seq').get();
    const result = messages.docs.map(doc => {
      const m = doc.data();
      return {role:m.role,body:m.body,createdAtMs:m.createdAtMs ?? dateMs(m.createdAt),seq:m.seq,amount:m.amount ?? 0};
    });
    if (!result.length && legacy(data)) result.push(legacy(data));
    return {success:true,messages:result,lastSeq:result.reduce((max,m)=>Math.max(max,m.seq || 0),0),canReply:!isAdmin && mayReply(data,uid)};
  }
  async function send(request, isAdmin) {
    const uid = uidOf(request);
    if (isAdmin) requireAdmin(request);
    const reportId = id(request.data?.reportId), requestId = id(request.data?.requestId);
    const body = typeof request.data?.body === 'string' ? request.data.body.trim() : '';
    if (!body || body.length > 2000) fail('invalid-argument','Message must be 1–2000 characters');
    const amount = isAdmin ? (request.data?.flowerAmount ?? 0) : 0;
    if (!Number.isInteger(amount) || amount < 0 || amount > 100) fail('invalid-argument','Invalid compensation');
    const rr = reportRef(reportId), tr = threadRef(reportId);
    const role = isAdmin ? 'admin' : 'player';
    const msg = tr.collection('messages').doc(`${role}_${uid}_${requestId}`);
    const rate = db.collection('support_mail_rate_limits').doc(uid);
    const now = Date.now();
    const result = await db.runTransaction(async tx => {
      const [rs,ts,ms,rateSnap] = await Promise.all([tx.get(rr),tx.get(tr),tx.get(msg),!isAdmin ? tx.get(rate) : Promise.resolve(null)]);
      if (!rs.exists) fail('not-found','Case not found');
      const data = rs.data(), recipient = owner(data);
      if (!recipient) fail('failed-precondition','Missing case owner');
      if (ts.exists && ts.data().ownerUid !== recipient) fail('failed-precondition','Case identity changed');
      if (!isAdmin && (data.type !== 'feedback' || data.reporterId !== uid || request.data?.expectedUid !== uid)) fail('permission-denied','Not your case');
      if (isAdmin && request.data?.expectedRecipientUid !== recipient) fail('failed-precondition','Case owner changed');
      if (ms.exists) {
        const old = ms.data();
        if (old.body !== body || old.amount !== amount) fail('already-exists','Request identifier already used');
        return {duplicate:true};
      }
      if (!isAdmin && !mayReply(data,uid)) fail('failed-precondition','Case is not replyable');
      if (isAdmin && ['resolved','rejected'].includes(data.status)) fail('failed-precondition','Case is already closed');
      if (!isAdmin && now - Number(rateSnap?.data()?.lastAtMs || 0) < 10000) fail('resource-exhausted','Please wait before sending another reply');
      const next = Number(ts.data()?.nextSeq || 1);
      if (isAdmin && request.data?.expectedLastSeq !== next - 1) fail('failed-precondition','New reply arrived; reopen the conversation');
      if (!Number.isSafeInteger(next) || next < 1 || next > 200) fail('resource-exhausted','Case reply limit reached; open a new case');
      // Read candidate notifications before any transaction write. The report and
      // thread documents serialize concurrent replies; never create a new row when
      // a support mail for this exact report already exists in the owner's mailbox.
      const user = db.collection('users').doc(recipient);
      let targetMail = null;
      let existingMail = false;
      if (isAdmin) {
        const candidates = await tx.get(user.collection('mailbox').where('reportId','==',reportId));
        const eligible = candidates.docs.filter(doc => ['cs_received','cs_reply'].includes(doc.data().type));
        eligible.sort((a,b) => (dateMs(b.data().createdAt) || 0) - (dateMs(a.data().createdAt) || 0) || a.ref.id.localeCompare(b.ref.id));
        const current = eligible.find(doc => doc.ref.id === ts.data()?.mailboxId) || eligible[0];
        targetMail = current?.ref || user.collection('mailbox').doc();
        existingMail = Boolean(current);
      }
      if (!ts.exists && legacy(data)) tx.create(tr.collection('messages').doc('legacy_admin'),legacy(data));
      tx.create(msg,{role,body,amount,seq:next,createdAtMs:now,createdAt:FieldValue.serverTimestamp()});
      tx.set(tr,{ownerUid:recipient,nextSeq:next+1,updatedAt:FieldValue.serverTimestamp(),...(isAdmin ? {mailboxId:targetMail.id} : {})},{merge:true});
      if (!isAdmin) {
        tx.set(rate,{lastAtMs:now},{merge:true});
        tx.update(rr,{status:'pending',supportThreadHasReplies:true,latestPlayerReply:body,lastPlayerReplyAt:FieldValue.serverTimestamp()});
      } else {
        tx.update(rr,{status:'resolved',adminReply:body,compensationFlowerPoints:amount,compensatedBy:uid,resolvedAt:FieldValue.serverTimestamp(),adminUpdatedAt:FieldValue.serverTimestamp(),adminUpdatedBy:uid,supportThreadHasReplies:true});
        const mailBody = amount ? `${body}\n\n已補償 ${amount} 點花花至您的帳號。` : body;
        const mailData = {type:'cs_reply',title:'客服回覆 💌',body:mailBody,caseNumber:String(data.caseNumber ?? ''),reportId,isRead:false,createdAt:FieldValue.serverTimestamp(),supportThreadSeq:next};
        // Updating the existing row preserves collection flags and other metadata.
        // createdAt is the inbox activity time; individual message times live in the thread.
        if (existingMail) tx.update(targetMail,mailData);
        else tx.create(targetMail,mailData);
        if (amount) {
          tx.update(user,{flowerPoints:FieldValue.increment(amount)});
          tx.create(user.collection('flower_logs').doc(),{title:'客服補償',amount,reason:'客服案件補償',reportId,adminReply:body,adminUid:uid,type:'cs_compensation',createdAt:FieldValue.serverTimestamp()});
        }
      }
      return {duplicate:false,caseNumber:String(data.caseNumber ?? ''),...(isAdmin ? {recipient,mailId:targetMail.id,updatedExistingMail:existingMail} : {})};
    });
    if (!isAdmin && !result.duplicate) {
      // Notification failure must not invalidate an already committed message.
      await Promise.allSettled([...adminUids].map(async adminUid => {
        try {
          const delivery = await sendToUserDevices(adminUid, {
            notification:{title:'📩 客服案件收到新回覆',body:`玩家已回覆案件 ${result.caseNumber || ''}，請至後台查看。`},
            data:{type:'admin_support_report',reportId,click_action:'FLUTTER_NOTIFICATION_CLICK'},
            android:{priority:'high',notification:{channelId:'high_importance_channel',priority:'high',defaultSound:true}},
            apns:{payload:{aps:{sound:'default'}}},
          });
          const counts = {reportId, tokenCount:delivery?.tokenCount || 0,
            successCount:delivery?.successCount || 0, failureCount:delivery?.failureCount || 0};
          if (counts.successCount === 0) logger.warn('Support reply push no accepted delivery',counts);
          else logger.info('Support reply push accepted by FCM',counts);
        } catch(e) { logger.warn('Support reply push failed',{reportId,code:String(e?.code || '')}); }
      }));
    }
    // Existing sendMailboxNotification only observes document creation. For an
    // updated row, send the normal mailbox notification explicitly, once per
    // committed request. A new row still uses the existing creation trigger.
    if (isAdmin && !result.duplicate && result.updatedExistingMail) {
      try {
        const delivery = await sendToUserDevices(result.recipient, {
          notification:{title:'客服回覆 💌',body:amount ? `${body}\n\n已補償 ${amount} 點花花至您的帳號。` : body},
          data:{type:'cs_reply',postId:'',mailId:result.mailId,click_action:'FLUTTER_NOTIFICATION_CLICK'},
          android:{priority:'high',notification:{channelId:'high_importance_channel',sound:'default',defaultVibrateTimings:true}},
          apns:{payload:{aps:{sound:'default',badge:0}}},
        });
        const counts = {reportId,tokenCount:delivery?.tokenCount || 0,successCount:delivery?.successCount || 0,failureCount:delivery?.failureCount || 0};
        if (!counts.successCount) logger.warn('Support mail update push no accepted delivery',counts);
        else logger.info('Support mail update push accepted by FCM',counts);
      } catch(e) { logger.warn('Support mail update push failed',{reportId,code:String(e?.code || '')}); }
    }
    return {success:true,duplicate:result.duplicate};
  }
  return {markAll,getThread,sendPlayer:r=>send(r,false),sendAdmin:r=>send(r,true)};
}
module.exports = {createSupportMailThreadHandlers};
