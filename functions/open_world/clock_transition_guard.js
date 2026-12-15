'use strict';
// Model suggestions are never permission for an unrequested scene cut.
// Explicit player transitions are resolved by the existing calendar parsers.
function naturalBudget(fixedMinutes) {
  const n=Number(fixedMinutes);
  return Number.isInteger(n)&&n>=1&&n<=120?n:5;
}
function allowNarratedMinutes(minutes,fixedMinutes) {
  return Number.isInteger(minutes)&&minutes>=1&&minutes<=naturalBudget(fixedMinutes);
}
function allowNarratedClock(base,candidate,fixedMinutes,toMinutes) {
  if(!base||!candidate||typeof toMinutes!=='function')return false;
  const delta=toMinutes(candidate)-toMinutes(base);
  return Number.isFinite(delta)&&delta>=0&&delta<=naturalBudget(fixedMinutes);
}
const CLOCK_DIRECTIVE='【時間推進權限】玩家明確指定的時間、已完成的轉場與創作者明訂的每輪時間規則優先。未有玩家授權的大幅跳時時，只描寫當前互動及本輪允許的自然經過；不要自行完成長時間等待、移動、睡眠、跳日或跨年，不把回憶、比喻、物品上的時間、預約、假設及其他人物的行程當成當前故事時間。若需要長轉場，停在轉場前讓玩家決定。重新生成保留已提交時鐘；狀態欄不得自行猜測時間。';
module.exports={naturalBudget,allowNarratedMinutes,allowNarratedClock,CLOCK_DIRECTIVE};
