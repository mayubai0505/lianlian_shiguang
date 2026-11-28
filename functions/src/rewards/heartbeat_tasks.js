"use strict";
const {monthlyV2Active} = require("../payments/purchase_benefits");
const {readPreviewFlags} = require("../payments/monthly_preview");
// Heartbeat Diary fixed daily awards. No amount, userId, date, or progress from client.
const TASKS = Object.freeze({
  dailyChatClaimed: {progress: 'dailyChatProgress', required: 3, amount: 5, title: '閒話家常'},
  storyChatClaimed: {progress: 'storyChatProgress', required: 1, amount: 5, title: '劇情推進'},
  likeClaimed: {progress: 'likeProgress', required: 3, amount: 5, title: '社群巡禮'},
  monthlyCardClaimed: {progress: null, required: 0, amount: 30, title: '星之契約'},
});
function taipeiDayKey(date) {
  return new Date(date.getTime() + 8 * 3600000).toISOString().slice(0, 10);
}
function firestoreDate(value) {
  if (!value) return null;
  if (value instanceof Date) return value;
  if (typeof value.toDate === 'function') return value.toDate();
  if (typeof value === 'string') {
    const parsed = new Date(value);
    return Number.isNaN(parsed.valueOf()) ? null : parsed;
  }
  return null;
}
// A 30*24h pass may touch 31 Taipei calendar dates. Daily gifts cover the
// first 30 dates; the expiry date is excluded, while other member perks
// remain valid until the exact expiry instant. Renewal extends this window.
function monthlyDailyEligible(until, current, preview = false) {
  return until instanceof Date && Number.isFinite(until.getTime()) &&
    until.getTime() > current.getTime() && (!monthlyV2Active(current, preview) || taipeiDayKey(current) < taipeiDayKey(until));
}
function taskRewardAmount(key, current, preview = false) { return key === "monthlyCardClaimed" && !monthlyV2Active(current, preview) ? 10 : TASKS[key].amount; }
function createHeartbeatTaskClaimHandler({db, FieldValue, HttpsError, now = () => new Date()}) {
  return async (request) => {
    const uid = request.auth?.uid;
    if (!uid) throw new HttpsError('unauthenticated', '請先登入');
    const key = request.data?.taskKey;
    if (typeof key !== 'string' || !Object.prototype.hasOwnProperty.call(TASKS, key)) {
      throw new HttpsError('invalid-argument', '無效的任務');
    }
    const task = TASKS[key];
    const current = now();
    const today = taipeiDayKey(current);
    const userRef = db.collection('users').doc(uid);
    const logRef = userRef.collection('flower_logs').doc(`heartbeat_${today.replace(/-/g, '')}_${key}`);
    return db.runTransaction(async (tx) => {
      const [userSnap, logSnap, flags] = await Promise.all([
        tx.get(userRef), tx.get(logRef),
        key === 'monthlyCardClaimed' ? readPreviewFlags({db,uid,tx,now:current}) : Promise.resolve({monthly:false}),
      ]);
      if (!userSnap.exists) throw new HttpsError('not-found', '找不到玩家資料');
      const user = userSnap.data() || {};
      const preview = key === 'monthlyCardClaimed' && flags.monthly;
      const amount = taskRewardAmount(key, current, preview);
      const resetAt = firestoreDate(user.lastTasksResetDate);
      if (!resetAt || taipeiDayKey(resetAt) !== today) {
        throw new HttpsError('failed-precondition', '今日任務進度尚未初始化');
      }
      const daily = user.dailyTasks || {};
      if (daily[key] === true || logSnap.exists) {
        return {claimed: false, alreadyClaimed: true, taskKey: key, amount: 0};
      }
      if (task.progress) {
        const progress = daily[task.progress];
        if (!Number.isInteger(progress) || progress < task.required) {
          throw new HttpsError('failed-precondition', '任務進度尚未達標');
        }
      } else {
        const until = firestoreDate(user.monthlySubEndDate);
        if (!monthlyDailyEligible(until, current, preview)) {
          throw new HttpsError('failed-precondition', '今日無可領取的月卡贈禮');
        }
      }
      if (!Number.isSafeInteger(user.flowerPoints) || user.flowerPoints < 0) {
        throw new HttpsError('failed-precondition', '花花餘額資料異常');
      }
      // Do not cross the Taipei day boundary while a transaction is retried.
      if (taipeiDayKey(now()) !== today) {
        throw new HttpsError('aborted', '日期已變更，請重新整理任務');
      }
      if (key === 'monthlyCardClaimed' && !monthlyDailyEligible(firestoreDate(user.monthlySubEndDate), now(), preview)) {
        throw new HttpsError('failed-precondition', '今日無可領取的月卡贈禮');
      }
      tx.update(userRef, {
        flowerPoints: FieldValue.increment(amount),
        [`dailyTasks.${key}`]: true,
      });
      tx.create(logRef, {
        title: `任務完成：${task.title}`,
        amount: amount,
        ...(preview ? {monthlyV2Preview:true} : {}),
        createdAt: FieldValue.serverTimestamp(),
      });
      return {claimed: true, alreadyClaimed: false, taskKey: key, amount: amount};
    });
  };
}
module.exports = {createHeartbeatTaskClaimHandler, taipeiDayKey, monthlyDailyEligible, taskRewardAmount, TASKS};
