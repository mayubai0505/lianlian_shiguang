'use strict';

// Opt-in v2 protocol. Account profile and the authorized world room change together.
const own = (o,k) => Object.prototype.hasOwnProperty.call(o,k);
const fields = ['profileName','name','height','appearance','occupation','intro'];
const genderValues = ['male','female','other','unset'];
const plain = v => v && typeof v === 'object' && !Array.isArray(v);
const trim = v => typeof v === 'string' ? v.trim() : '';
const len = v => [...v].length;
const identityFor = p => [['身高',p.height],['外貌',p.appearance],['職業',p.occupation],['關於這個我',p.intro]]
  .filter(([,v])=>trim(v)).map(([k,v])=>`${k}：${trim(v)}`).join('\n');

function prepareMutation({mutation, account, room, uid, worldId, HttpsError, updatedAt}) {
  const fail = (code, message) => { throw new HttpsError(code,message); };
  if (!room || room.userId !== uid || room.worldId !== worldId)
    fail('permission-denied','沒有設定這個世界房間的權限');
  if (!account) fail('failed-precondition','拾光檔案已不存在，請重新選擇');
  if (!plain(mutation) || !['create','edit','select','clear'].includes(mutation.operation))
    fail('invalid-argument','身分操作無效');
  const op = mutation.operation;
  const id = trim(mutation.profileId);
  if (op !== 'clear' && (!id || !/^[A-Za-z0-9_-]{1,128}$/.test(id)))
    fail('invalid-argument','身分 ID 無效');
  if (op === 'clear' && id) fail('invalid-argument','身分操作無效');
  if (own(account,'profiles') && !Array.isArray(account.profiles))
    fail('failed-precondition','拾光檔案資料異常，請重新選擇');
  const profiles = [...(account.profiles || [])];
  const matches = profiles.map((p,i)=>String(p?.id ?? '').trim()===id?i:-1).filter(i=>i>=0);
  if (id && matches.length > 1) fail('failed-precondition','拾光檔案資料異常，請重新選擇');
  const index = id && matches.length ? matches[0] : -1;
  let selected = index >= 0 ? profiles[index] : null;
  let changed = false;
  if (op === 'create' || op === 'edit') {
    if (op === 'create' && id === 'default') fail('invalid-argument','身分 ID 無效');
    if (op === 'edit' && index < 0) fail('failed-precondition','拾光檔案已不存在，請重新選擇');
    const input = mutation.profile;
    if (!plain(input) || fields.some(k=>typeof input[k] !== 'string') ||
        (own(input,'gender') && !genderValues.includes(input.gender)))
      fail('invalid-argument','身分資料無效');
    const clean = Object.fromEntries(fields.map(k=>[k,trim(input[k])]));
    if (!clean.profileName || len(clean.profileName)>2000 || len(clean.name)>40 || len(identityFor(clean))>2000)
      fail('invalid-argument','身分資料超過字數限制或未填寫');
    if (own(input,'gender')) clean.gender = input.gender;
    if (op === 'create' && index >= 0) {
      // Only a byte-equivalent retry can reuse a create ID; never overwrite another profile.
      if (fields.some(k=>trim(selected[k])!==clean[k]) ||
          (selected.gender ?? null)!==(clean.gender ?? null))
        fail('already-exists','拾光檔案已存在，請重新選擇');
    } else {
      if (op === 'create' && profiles.length >= 10) fail('failed-precondition','拾光檔案已達上限');
      selected = {...(op==='edit'?selected:{}), ...clean, id, updatedAt};
      delete selected.characterId;
      if (index >= 0) profiles[index]=selected; else profiles.push(selected);
      changed=true;
    }
  } else if (op === 'select' && !selected) {
    fail('failed-precondition','拾光檔案已不存在，請重新選擇');
  }
  if (op === 'clear') selected=null;
  const rooms = plain(account.roomProfiles) ? {...account.roomProfiles} : {};
  const key = `world_${worldId}`;
  if (selected) rooms[key]=id; else delete rooms[key];
  const playerWorldProfile = selected ? {profileId:id,nickname:trim(selected.name),identity:identityFor(selected),
    ...(genderValues.includes(selected.gender)?{gender:selected.gender}:{})} : {nickname:'',identity:''};
  if (len(playerWorldProfile.nickname)>40 || len(playerWorldProfile.identity)>2000)
    fail('invalid-argument','身分資料超過字數限制');
  const accountUpdate = {roomProfiles:rooms,...(changed?{profiles,profileSchemaVersion:2,hasHandledProfileIntro:true,hasSkippedProfile:true}:{})};
  return {accountUpdate, playerWorldProfile, profiles, selectedProfileId:selected?id:null};
}

async function saveWorldProfileAtomic({db, room, uid, worldId, mutation, HttpsError, FieldValue}) {
  const ownerRef = db.collection('users').doc(uid);
  return db.runTransaction(async tx=>{
    const [roomSnap,ownerSnap] = await Promise.all([tx.get(room),tx.get(ownerRef)]);
    const plan=prepareMutation({mutation,account:ownerSnap.exists?ownerSnap.data():null,
      room:roomSnap.exists?roomSnap.data():null,uid,worldId,HttpsError,updatedAt:new Date().toISOString()});
    tx.update(ownerRef,plan.accountUpdate);
    tx.update(room,{playerWorldProfile:plan.playerWorldProfile,profileUpdatedAt:FieldValue.serverTimestamp()});
    return {ok:true,profileMutationApplied:true,profiles:plan.profiles,selectedProfileId:plan.selectedProfileId};
  });
}
module.exports={prepareMutation,saveWorldProfileAtomic};
