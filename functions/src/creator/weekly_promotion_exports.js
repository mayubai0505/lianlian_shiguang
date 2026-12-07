'use strict';
const {onCall,HttpsError} = require('firebase-functions/v2/https');
const {onSchedule} = require('firebase-functions/v2/scheduler');
const {getApps,initializeApp} = require('firebase-admin/app');
const {getFirestore} = require('firebase-admin/firestore');
const {createWeeklyPromotionService} = require('./weekly_promotion');
if (!getApps().length) initializeApp();
const service = createWeeklyPromotionService({db:getFirestore(),appId:'lianlianshiguang'});
const options = {region:'asia-east1',timeoutSeconds:60,memory:'256MiB',maxInstances:3};
exports.getWeeklyCreatorPromotions = onCall(options, async request => {
  if (!request.auth?.uid) throw new HttpsError('unauthenticated','Sign in required');
  return service.refresh();
});
exports.refreshWeeklyCreatorPromotions = onSchedule({...options,schedule:'0 0 * * 1',timeZone:'Asia/Taipei'}, async () => { await service.refresh(); });
