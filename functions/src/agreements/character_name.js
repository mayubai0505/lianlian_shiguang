'use strict';

async function resolveRoleAgreementCharacterName({db,APP_ID,uid,characterId,fallback=''}) {
  const base=db.collection('artifacts').doc(APP_ID);
  for (const ref of [base.collection('public_characters').doc(characterId),
    base.collection('users').doc(uid).collection('private_characters').doc(characterId)]) {
    try {
      const snap=await ref.get();
      const name=String(snap.data()?.name||'').trim();
      if(snap.exists&&name)return name.slice(0,60);
    } catch (_) { /* keep delivery available if a name lookup fails */ }
  }
  return String(fallback||'').trim().slice(0,60)||'角色';
}
module.exports={resolveRoleAgreementCharacterName};
