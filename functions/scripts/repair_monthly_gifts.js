const {initializeApp, applicationDefault} = require('firebase-admin/app');
const {getFirestore, FieldValue} = require('firebase-admin/firestore');
const {prepareMonthlyGift, catalogItems} = require('../src/notifications/collectible_gifts');
const {monthlyV2Active} = require('../src/payments/purchase_benefits');

initializeApp({
  credential: applicationDefault(),
  projectId: 'lianlianshiguang'
});

const db = getFirestore();
const root = db.collection('artifacts').doc('lianlianshiguang');
const exclude = process.argv[2];
const apply = process.argv.includes('--apply');

async function main() {
  if (!exclude || exclude.startsWith('--')) {
    throw Error('Excluded owner UID required');
  }

  const config = (await root.collection('monthly_gift_config').doc('v1').get()).data();

  if (!config || config.enabled !== true) {
    throw Error('Monthly gift delivery is disabled');
  }

  const items = await catalogItems(db, config.items);

  if (!items || items.length !== 10 ||
      !items.some(i => i.itemType === 'avatar_frame') ||
      !items.some(i => ['sticker','stickers'].includes(i.itemType)) ||
      !items.some(i => ['background','chat_background','scene_background'].includes(i.itemType))) {
    throw Error('Monthly gift catalog incomplete');
  }

  if (!monthlyV2Active(new Date(), false)) {
    throw Error('Monthly gift launch is not active');
  }

  const collection = root.collection('monthly_gift_eligibility');
  if (!(await collection.doc(exclude).get()).exists) {
    throw Error('Excluded UID not found. Check owner UID.');
  }

  const snap = await collection.get();
  const results = [];

  for (const doc of snap.docs) {
    const uid = doc.id;
    const userRef = db.collection('users').doc(uid);
    const mailRef = userRef.collection('mailbox').doc('collectible_gift_monthly_v1');

    if (uid === exclude) {
      results.push({uid, status:'OWNER_SKIPPED'});
      continue;
    }

    if (doc.data().issued === true) {
      results.push({uid, status:'ALREADY_ISSUED'});
      continue;
    }

    if (doc.data().eligible !== true || doc.data().issued !== false) {
      results.push({uid, status:'REVIEW'});
      continue;
    }

    const [user, mail] = await Promise.all([userRef.get(), mailRef.get()]);

    if (!user.exists || user.data().accountDeleteRequested === true) {
      results.push({uid, status:'ACCOUNT_SKIPPED'});
      continue;
    }

    if (mail.exists) {
      results.push({uid, status:'MAIL_EXISTS_REVIEW'});
      continue;
    }

    if (!apply) {
      results.push({uid, status:'PENDING'});
      continue;
    }

    try {
      await db.runTransaction(async tx => {
        const [state, u, m] = await Promise.all([
          tx.get(doc.ref), tx.get(userRef), tx.get(mailRef)
        ]);

        if (!state.exists ||
            state.data().eligible !== true ||
            state.data().issued !== false ||
            !u.exists ||
            u.data().accountDeleteRequested === true ||
            m.exists) return;

        const plan = await prepareMonthlyGift({
          db, tx, userRef, user:u.data(), FieldValue
        });

        plan();
      });

      const [state, mail] = await Promise.all([doc.ref.get(), mailRef.get()]);
      results.push({
        uid,
        status:state.data()?.issued === true && mail.exists
          ? 'ISSUED_CONFIRMED' : 'REVIEW'
      });
    } catch (e) {
      results.push({uid, status:'ERROR', error:e.message});
    }
  }

  console.table(results);
  console.log(apply ? 'APPLY COMPLETE' : 'DRY RUN - NO WRITES');
}

main().catch(e => {
  console.error(e.message);
  process.exitCode = 1;
});
