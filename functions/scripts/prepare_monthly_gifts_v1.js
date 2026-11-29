'use strict';
// Run from functions/ with Firebase Admin SDK installed and operator-provided ADC.
// Default is local dry run. --apply uploads assets and creates DISABLED gift config.
const fs=require('node:fs');
const path=require('node:path');
const crypto=require('node:crypto');
const PROJECT='lianlianshiguang', EVENT='monthly_gifts_v1';
const dir=path.resolve(__dirname,'../../assets/images/monthly_gifts_v1');
const items=[
 {itemId:'frame',file:'frame.png',itemType:'avatar_frame',name:'蝶月之約頭像框',description:'月光與蝴蝶締結的約定。'},
 {itemId:'background',file:'background.webp',itemType:'chat_background',name:'月庭拾光',description:'月光下的蝴蝶花園。'},
 ...[
 ['good_morning','早安','開心',['早安','問候','咖啡','蝴蝶']],
 ['good_night','晚安','平靜',['晚安','睡覺','月亮','蝴蝶']],
 ['miss_you','想你了','思念',['想念','愛心','蝴蝶']],
 ['hug','抱抱','親暱',['抱抱','擁抱','愛心','蝴蝶']],
 ['hard_work','辛苦了','關懷',['辛苦了','安慰','咖啡','蝴蝶']],
 ['yay','好耶','開心',['開心','歡呼','蝴蝶']],
 ['sad','委屈','難過',['委屈','難過','蝴蝶']],
 ['with_you','陪你','溫柔',['陪伴','安慰','蝴蝶']]
 ].map(([id,name,baseEmotion,visualTags])=>({itemId:`sticker_${id}`,file:`sticker_${id}.png`,itemType:'sticker',name:`蝶月小戀・${name}`,stickerName:name,baseEmotion,visualTags,visualDescription:`紫藍色蝴蝶仙子小戀的「${name}」貼圖`,analysisSource:'manual'}))
];
const all=[...items,{itemId:'badge',file:'badge.png',name:'蝶月月契徽章'}];
const sha=buffer=>crypto.createHash('sha256').update(buffer).digest('hex');
const arg=process.argv.slice(2);
async function main(){
 for(const item of all){const file=path.join(dir,item.file);item.bytes=fs.readFileSync(file);item.hash=sha(item.bytes);}
 console.table(all.map(({itemId,file,bytes})=>({itemId,file,bytes:bytes.length}))); 
 if(!arg.includes('--apply')){console.log('DRY RUN: no Firebase writes. Add --apply --bucket=<actual bucket> only after checking artwork.');return;}
 const bucketName=arg.find(x=>x.startsWith('--bucket='))?.slice(9);
 if(!bucketName || ![`${PROJECT}.appspot.com`,`${PROJECT}.firebasestorage.app`].includes(bucketName))throw Error('Specify the verified project bucket with --bucket=...');
 const {initializeApp,applicationDefault}=require('firebase-admin/app');
 const {getFirestore,FieldValue}=require('firebase-admin/firestore');
 const {getStorage}=require('firebase-admin/storage');
 const app=initializeApp({credential:applicationDefault(),projectId:PROJECT,storageBucket:bucketName});
 const db=getFirestore(app), bucket=getStorage(app).bucket(bucketName), root=db.collection('artifacts').doc(PROJECT);
 const config=root.collection('monthly_gift_config').doc('v1');
 const refs=items.map(i=>root.collection('events').doc(EVENT).collection('shop_items').doc(i.itemId));
 const existing=await db.getAll(config,...refs);if(existing.some(s=>s.exists))throw Error('Catalog or config already exists. Refusing to overwrite; inspect existing records manually.');
 for(const item of all){
  const objectPath=`monthly_gifts/v1/${item.file}`, file=bucket.file(objectPath);
  const token=crypto.randomUUID();
  try{await file.save(item.bytes,{resumable:false,validation:'crc32c',preconditionOpts:{ifGenerationMatch:0},metadata:{contentType:item.file.endsWith('.webp')?'image/webp':'image/png',cacheControl:'public, max-age=31536000, immutable',metadata:{firebaseStorageDownloadTokens:token,sha256:item.hash}}});}catch(e){if(Number(e.code)!==412)throw e;}
  const [metadata]=await file.getMetadata();const stored=metadata.metadata||{};
  if(stored.sha256!==item.hash||!stored.firebaseStorageDownloadTokens)throw Error(`Storage conflict: ${objectPath}. Refusing to overwrite.`);
  item.imageUrl=`https://firebasestorage.googleapis.com/v0/b/${encodeURIComponent(bucketName)}/o/${encodeURIComponent(objectPath)}?alt=media&token=${encodeURIComponent(stored.firebaseStorageDownloadTokens.split(',')[0])}`;
 }
 const batch=db.batch();
 items.forEach((item,i)=>{const {bytes,hash,file,itemId,...data}=item;batch.create(refs[i],{...data,itemId,eventId:EVENT,price:0,isActive:false,createdAt:FieldValue.serverTimestamp()});});
 batch.create(config,{enabled:false,title:'拾光月契・蝶月之約',body:'感謝你與我們締結月契，請收下這份專屬收藏。',items:items.map(({itemId})=>({eventId:EVENT,itemId})),createdAt:FieldValue.serverTimestamp()});
 await batch.commit();console.log('Catalog created. Gift delivery remains disabled. Badge is not a claimable attachment.');
}
main().catch(e=>{console.error(e.message);process.exitCode=1;});
