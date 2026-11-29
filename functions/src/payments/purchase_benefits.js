'use strict';
// Taiwan 2026-12-01 00:00, shared across verified Apple/Google orders.
const FIRST_PURCHASE_BONUS_CHANGE_AT = Date.parse('2026-11-30T16:00:00.000Z');
const MONTHLY_V2_START_AT = FIRST_PURCHASE_BONUS_CHANGE_AT;
function monthlyV2Active(at = Date.now(), preview = false) { return preview === true || Number(at) >= MONTHLY_V2_START_AT; }
function verifiedPurchaseTimeMs(value, fallbackNow) {
  const ms = typeof value === 'number' ? value :
    (typeof value === 'string' && /^\d+$/.test(value) ? Number(value) : Date.parse(value));
  return Number.isFinite(ms) && ms > 0 && ms <= fallbackNow.getTime() + 86400000
    ? ms : fallbackNow.getTime();
}
function monthlyEndMs(raw) {
  const end = typeof raw?.toDate === 'function' ? raw.toDate() : new Date(raw || 0);
  return end.getTime();
}
const DAY = 86400000;
function membershipPeriods(user) {
  return (Array.isArray(user.monthlyMembershipPeriods) ? user.monthlyMembershipPeriods : [])
    .filter(x => x && Number.isSafeInteger(x.start) && Number.isSafeInteger(x.end) && x.end > x.start)
    .map(x => ({start:x.start,end:x.end}));
}
// The activation time is the trusted server fulfillment time. For renewals
// the continuous entitlement is extended, retaining earlier expiry windows.
function extendMembership(user, current) {
  const now = current.getTime(), oldEnd = monthlyEndMs(user.monthlySubEndDate);
  const active = Number.isFinite(oldEnd) && oldEnd > now;
  const start = active ? oldEnd : now;
  // Do not shorten a paid renewal merely because the client had stale UI.
  const end = start + 30 * DAY;
  const periods = membershipPeriods(user);
  const last = periods[periods.length - 1];
  if (last && last.end === start) last.end = end;
  else periods.push({start: active ? now : start, end});
  return {active, start, end, periods:periods.slice(-120)};
}
function membershipAt(user, purchaseTimeMs, current) {
  const periods = membershipPeriods(user);
  const expiry = monthlyEndMs(user.monthlySubEndDate);
  const active = Number.isFinite(expiry) && expiry > current.getTime();
  // A later refund/admin expiry must not be ignored for still-active periods.
  const effective = periods.some(p => purchaseTimeMs >= p.start && purchaseTimeMs < p.end &&
    (p.end <= current.getTime() || purchaseTimeMs < expiry));
  if (effective) return {member:true, review:false};
  // Legacy records have no start. Keep ordinary immediate orders compatible,
  // but flag ambiguous older orders rather than guessing eligibility.
  const lag = current.getTime() - purchaseTimeMs;
  if (active && purchaseTimeMs < expiry && lag >= -60000 && lag <= 300000 &&
      (!periods.length || purchaseTimeMs >= periods[periods.length-1].start)) return {member:true,review:false};
  const review = lag > 300000 && (Number.isFinite(expiry) && expiry > 0 || periods.length > 0) &&
    (!periods.length || purchaseTimeMs < periods[0].start);
  return {member:false,review};
}
function purchaseBenefits({base, monthly, productId, user, purchaseTimeMs, current, preview = false, monthlyPreview = false}) {
  // First-purchase eligibility is per verified SKU both before and after the cutoff.
  // Only the bonus rate changes at the cutoff; never reset existing SKU history.
  const legacyDouble = purchaseTimeMs < FIRST_PURCHASE_BONUS_CHANGE_AT && !preview;
  const history = Array.isArray(user.purchaseHistory) ? user.purchaseHistory : [];
  if (!monthly && (typeof productId !== 'string' || !/^(?:com\.lianlian\.points_\d+|web_points_\d+)$/.test(productId))) {
    throw new Error('Missing or invalid verified points product ID');
  }
  const first = !monthly && !history.includes(productId);
  const {member, review:memberBonusReview} = monthly || !monthlyV2Active(purchaseTimeMs, monthlyPreview) ? {member:false,review:false} : membershipAt(user,purchaseTimeMs,current);
  const firstPurchasePercent = first
    ? (legacyDouble ? 100 : 20) : 0;
  const memberBonusPercent = member ? 5 : 0;
  const firstPurchaseBonusPoints = Math.floor(base * firstPurchasePercent / 100);
  const memberBonusPoints = Math.floor(base * memberBonusPercent / 100);
  const bonusPercent = firstPurchasePercent + memberBonusPercent;
  const bonusPoints = firstPurchaseBonusPoints + memberBonusPoints;
  const bonusType = first && member ? 'first_purchase_and_monthly_member' :
    first ? 'first_purchase' : member ? 'monthly_member' : 'none';
  return {first, bonusType, bonusPercent, bonusPoints, firstPurchasePercent, memberBonusReview,
    memberBonusPercent, firstPurchaseBonusPoints, memberBonusPoints, amount:base+bonusPoints};
}
function purchaseLogTitle(monthly, amount, bonusType, bonusPercent) {
  if (monthly) return '啟動：星光契約（月卡立即贈點）';
  const suffix = bonusType === 'first_purchase_and_monthly_member' ? `（含首購加贈${bonusPercent-5}%及月卡會員加贈5%）` :
    bonusType === 'first_purchase' ? `（含首購加贈${bonusPercent}%）` :
    bonusType === 'monthly_member' ? `（含月卡會員加贈${bonusPercent}%）` : '';
  return `儲值：${amount} 點${suffix}`;
}
module.exports = {MONTHLY_V2_START_AT,monthlyV2Active,FIRST_PURCHASE_BONUS_CHANGE_AT,verifiedPurchaseTimeMs,purchaseBenefits,purchaseLogTitle,extendMembership,membershipAt};
