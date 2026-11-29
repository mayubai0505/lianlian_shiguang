'use strict';
const {canonicalPlayerGender}=require('../src/chat/player_identity');
const clean=(v,n)=>String(v??'').trim().slice(0,n);
const gender=v=>({'男性':'male','女性':'female','其他':'other','未設定':'unset'})[canonicalPlayerGender(v)];
function resolveWorldPlayerIdentity(saved={}, account={}) {
  const id=clean(saved.profileId,128);
  const name=clean(account.nickname||account.displayName||account.name,40);
  const selected=id&&id!=='default'&&Array.isArray(account.profiles)?account.profiles.find(p=>String(p?.id??'').trim()===id):null;
  if(selected){
    const identity=[['年齡',selected.age],['生日',selected.birthday],['身高',selected.height],['外貌',selected.appearance],['職業背景',selected.occupation],['自我介紹',selected.intro]].filter(([,v])=>clean(v,1200)).map(([k,v])=>`${k}：${clean(v,1200)}`).join('\n').slice(0,2000);
    return {profileId:id,nickname:clean(selected.name,40)||name,identity,gender:gender(selected.gender)||'unset'};
  }
  if(id==='default')return {profileId:id,nickname:name,identity:'',gender:gender(account.gender)||'unset'};
  // Preserve legacy world-only profiles and deleted-profile snapshots. Never select another profile.
  return {...saved,nickname:clean(saved.nickname,40)||name,identity:clean(saved.identity,2000),gender:gender(saved.gender)||(!saved.nickname&&!saved.identity&&!id?gender(account.gender):undefined)};
}
module.exports={resolveWorldPlayerIdentity};
