"use strict";
// Account birthday (not the selected fictional character profile), Taipei civil date.
function dateOf(value) {
  if (!value) return null;
  const d = typeof value.toDate === 'function' ? value.toDate() : value instanceof Date ? value : null;
  return d && Number.isFinite(d.getTime()) ? d : null;
}
function taipeiDay(value) {
  const d = dateOf(value);
  return d ? new Date(d.getTime()+8*3600000).toISOString().slice(0,10) : null;
}
// Legacy profile editors store a civil date as a string (birthday or birthDate).
// Do not interpret it as an instant or move it to the following day by adding an offset.
function civilBirthday(value) {
  if (typeof value !== 'string') return null;
  const m = value.trim().match(/^(\d{4})-(\d{2})-(\d{2})(?:T\d{2}:\d{2}(?::\d{2}(?:\.\d{1,9})?)?(?:Z|[+-]\d{2}:?\d{2})?)?$/u);
  if (!m) return null;
  const y=Number(m[1]), month=Number(m[2]), day=Number(m[3]);
  if(y<1000 || month<1 || month>12 || day<1 || day>31) return null;
  const check=new Date(Date.UTC(y,month-1,day));
  return check.getUTCFullYear()===y && check.getUTCMonth()===month-1 && check.getUTCDate()===day ? `${m[1]}-${m[2]}-${m[3]}` : null;
}
function accountBirthdayDay(data,now=new Date()) {
  // The actual EditProfilePage reads/writes birthday. Older code used userBirthday
  // and ProfileService used birthDate. The current editor's date takes priority.
  const value=civilBirthday(data?.birthday) || taipeiDay(data?.userBirthday) || civilBirthday(data?.birthDate);
  return value && value<=taipeiDay(now) ? value : null;
}
function daysBetween(a,b) { return (Date.parse(a+'T00:00:00Z')-Date.parse(b+'T00:00:00Z'))/86400000; }
function birthdayEligibility(data,now,state={}) {
  const dateKey=taipeiDay(now), birth=accountBirthdayDay(data,now);
  if (!birth || birth.slice(5)!==dateKey.slice(5)) return {active:false,dateKey};
  if (state.activeDate===dateKey && state.birthdayMonthDay===birth.slice(5)) return {active:true,dateKey};
  const setDay=taipeiDay(data?.birthdaySetTimestamp);
  // Preserve the existing first-claim exception and 30-day birthday-change cooldown.
  // Do not infer a legacy grant merely from a birthday timestamp written today.
  const first=data?.isFirstBirthdayRewardClaimed!==true && !state.activeDate;
  const cooled=!!setDay && daysBetween(dateKey,setDay)>=30;
  const priorGrant=typeof state.activeDate==='string' && /^\d{4}-\d{2}-\d{2}$/.test(state.activeDate);
  const active=(first||cooled) && (!priorGrant || daysBetween(dateKey,state.activeDate)>=30);
  return {active,dateKey,birthdayMonthDay:birth.slice(5)};
}
async function getBirthdayChatBenefit({db,FieldValue,uid,now=new Date(),accountSnapshot,claimPopup=false}) {
  const userRef=db.collection('users').doc(uid);
  const snap=accountSnapshot || await userRef.get();
  const dateKey=taipeiDay(now);
  const birth=accountBirthdayDay(snap.data(),now);
  if (!snap.exists || !birth || birth.slice(5)!==dateKey.slice(5)) return {active:false,dateKey,showPopup:false};
  // This collection is server-managed; client read/write access must be denied by rules.
  const ref=db.collection('birthday_chat_benefits').doc(uid);
  return db.runTransaction(async tx=>{
    const [account,grant]=await Promise.all([tx.get(userRef),tx.get(ref)]);
    if(!account.exists) return {active:false,dateKey,showPopup:false};
    const data=account.data()||{}, state=grant.data()||{};
    const status=birthdayEligibility(data,now,state);
    if(!status.active) return {active:false,dateKey,showPopup:false};
    const showPopup=claimPopup && state.popupDate!==dateKey;
    if(state.activeDate!==dateKey || showPopup){
      tx.set(ref,{activeDate:dateKey,birthdayMonthDay:accountBirthdayDay(data,now).slice(5),
        ...(showPopup?{popupDate:dateKey}:{}),updatedAt:FieldValue.serverTimestamp()},{merge:true});
      if(data.isFirstBirthdayRewardClaimed!==true){
        tx.update(userRef,{isFirstBirthdayRewardClaimed:true,
          ...(!data.birthdaySetTimestamp?{birthdaySetTimestamp:FieldValue.serverTimestamp()}:{} )});
      }
    }
    return {active:true,dateKey,showPopup};
  });
}
function birthdayGreetingDirective({world=false,already=false,regenerate=false}={}){
  if(already||regenerate) return '\n【生日提醒】今天是玩家的真實生日；若本房間今天已安排生日祝福，不要每輪重複祝賀。自然延續對話；重新生成可保留原情境中的祝福，不要額外重複。';
  return '\n【生日互動】今天是玩家的真實生日。請以角色本人的個性，在本輪適合的語境中自然提及生日並送上真誠祝福，不要背誦系統通知，不提免費、花花、帳號資料或後端。'+(world?'只由合理知情、已出場的角色自然祝福；不可令所有 NPC 憑空知道，不可改寫虛構世界日期或強制跳轉場景。':'不得擅自替玩家說話或行動，也不要改動既有故事日期。');
}
module.exports={taipeiDay,civilBirthday,accountBirthdayDay,birthdayEligibility,getBirthdayChatBenefit,birthdayGreetingDirective};
