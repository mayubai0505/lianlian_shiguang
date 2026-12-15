'use strict';

// Backfill only the existing, recorded v1 entitlements; never replay purchases.
function createMonthlyGiftSweep({db, FieldValue, appId='lianlianshiguang',
  logger=console, helpers, isActive, now=()=>new Date(), clock=Date.now}) {
  const {prepareMonthlyGift, catalogItems} = helpers || require('./collectible_gifts');
  const monthlyV2Active = isActive || require('../payments/purchase_benefits').monthlyV2Active;
  const root = db.collection('artifacts').doc(appId);
  const configRef = root.collection('monthly_gift_config').doc('v1');
  const eligibility = root.collection('monthly_gift_eligibility');
  const mailId = 'collectible_gift_monthly_v1';
  const expectedIds = ['frame','background','sticker_good_morning','sticker_good_night',
    'sticker_miss_you','sticker_hug','sticker_hard_work','sticker_yay','sticker_sad','sticker_with_you'];
  const correctRefs = refs => Array.isArray(refs) && refs.length===expectedIds.length &&
    refs.every(r => r?.eventId==='monthly_gifts_v1') &&
    expectedIds.every(id => refs.filter(r=>r.itemId===id).length===1);
  const correctCatalog = items => Array.isArray(items) && items.length===10 &&
    items.every(i=>i.itemId==='frame' ? i.itemType==='avatar_frame' :
      i.itemId==='background' ? ['background','chat_background','scene_background'].includes(i.itemType) :
      ['sticker','stickers'].includes(i.itemType));
  const excluded = (data,uid) => Array.isArray(data.sweepExcludedUids) && data.sweepExcludedUids.includes(uid);

  return async function sweepMonthlyGifts() {
    const started = clock();
    const counts = {scanned:0,issued:0,alreadyIssued:0,excluded:0,review:0,errors:0,interrupted:false};
    if (!monthlyV2Active(now(),false)) {logger.info('monthly_gift_sweep_not_active'); return counts;}
    const config = (await configRef.get()).data() || {};
    if (config.enabled !== true) {logger.warn('monthly_gift_sweep_disabled'); return counts;}
    if (!correctRefs(config.items) || !correctCatalog(await catalogItems(db,config.items,null,appId))) {
      logger.error('monthly_gift_sweep_invalid_catalog');
      throw Error('Monthly gift v1 catalog invalid');
    }
    let cursor;
    while (true) {
      if (clock()-started >= 120000) {counts.interrupted=true;break;}
      // Firestore implicitly orders equality-only queries by document ID.
      let query = eligibility.where('issued','==',false).limit(100);
      if (cursor) query=query.startAfter(cursor);
      const page=await query.get();
      if (page.empty) break;
      for (const candidate of page.docs) {
        if (clock()-started >= 120000) {counts.interrupted=true;break;}
        counts.scanned++;
        const uid=candidate.id;
        if (excluded(config,uid)) {counts.excluded++;continue;}
        const userRef=db.collection('users').doc(uid);
        const mailRef=userRef.collection('mailbox').doc(mailId);
        try {
          const status=await db.runTransaction(async tx=>{
            const [state,user,mail,currentConfig]=await Promise.all([
              tx.get(candidate.ref),tx.get(userRef),tx.get(mailRef),tx.get(configRef)
            ]);
            const s=state.data()||{}, c=currentConfig.data()||{};
            if (c.enabled!==true || !monthlyV2Active(now(),false)) return 'stopped';
            if (excluded(c,uid)) return 'excluded';
            if (s.issued===true) return 'alreadyIssued';
            if (!state.exists || s.eligible!==true || s.issued!==false ||
                !user.exists || user.data().accountDeleteRequested===true || mail.exists) return 'review';
            // Revalidate inside the same transaction so changed configuration
            // or an incomplete v1 catalog cannot generate a partial gift.
            if (!correctRefs(c.items) || !correctCatalog(await catalogItems(db,c.items,tx,appId))) return 'invalidCatalog';
            const plan=await prepareMonthlyGift({db,tx,userRef,user:user.data(),FieldValue,appId,now:now(),preview:false});
            plan();
            return 'planned';
          });
          if (status==='stopped' || status==='invalidCatalog') {
            counts.interrupted=true;
            logger.warn('monthly_gift_sweep_stopped',{reason:status});
            break;
          }
          if (status==='planned') {
            const [state,mail]=await Promise.all([candidate.ref.get(),mailRef.get()]);
            if (state.data()?.issued===true && mail.exists) counts.issued++;
            else {counts.review++;logger.warn('monthly_gift_sweep_verify_review',{uid});}
          } else {
            counts[status]++;
            if (status==='review') logger.warn('monthly_gift_sweep_review',{uid});
          }
        } catch(e) {
          counts.errors++;
          logger.error('monthly_gift_sweep_player_error',{uid,code:e?.code||'unknown'});
        }
      }
      if (counts.interrupted || page.size<100) break;
      cursor=page.docs[page.docs.length-1];
    }
    logger.info('monthly_gift_sweep_summary',counts);
    if (counts.errors || counts.interrupted) throw Error('Monthly gift sweep incomplete; see summary');
    return counts;
  };
}
module.exports={createMonthlyGiftSweep};
