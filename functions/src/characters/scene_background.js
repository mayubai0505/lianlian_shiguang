'use strict';
// CREATOR_SCENE_BACKGROUND_V1. Read only from the verified character's scene.
const validId=x=>typeof x==='string'&&x.length>0&&x.length<=300&&!x.includes('/')&&x!=='.'&&x!=='..';
async function loadSceneBackground({db,appId,userId,characterId,source,room}) {
 if(![appId,userId,characterId].every(validId)||!room||room.userId!==userId||String(room.characterId||'')!==characterId||room.activeSceneType!=='creator'||!validId(room.activeSceneId))return '';
 const base=db.collection('artifacts').doc(appId);
 let character;
 if(source==='public_characters')character=base.collection('public_characters').doc(characterId);
 else if(source==='private_characters')character=base.collection('users').doc(userId).collection('private_characters').doc(characterId);
 else return '';
 const id=room.activeSceneId;
 const [scene,background]=await Promise.all([character.collection('scenes').doc(id).get(),character.collection('scene_backgrounds').doc(id).get()]);
 if(!scene.exists||!background.exists)return '';
 const text=background.data()?.background;
 return typeof text==='string'?Array.from(text.trim()).slice(0,6000).join(''):'';
}
module.exports={loadSceneBackground};
