'use strict';
const {loadSceneBackground:load}=require('./scene_background');
const assert=require('node:assert/strict');
const test=require('node:test');
const publicPath='artifacts/app/public_characters/c';
const privatePath='artifacts/app/users/u/private_characters/c';
function setup(entries){const reads=[];const make=(p='')=>({collection:k=>make(p+'/'+k),doc:k=>make(p+'/'+k),get:async()=>{let q=p.slice(1);reads.push(q);return {exists:Object.hasOwn(entries,q),data:()=>entries[q]};}});return {db:make(),reads};}
const room={userId:'u',characterId:'c',activeSceneType:'creator',activeSceneId:'s'};
function args(db,changes={}){return {db,appId:'app',userId:'u',characterId:'c',source:'public_characters',room,...changes};}
const entries={[publicPath+'/scenes/s']:{title:'A'},[publicPath+'/scene_backgrounds/s']:{background:'secret'},[privatePath+'/scenes/s']:{},[privatePath+'/scene_backgrounds/s']:{background:'private'}};
test('public creator scene',async()=>{const {db,reads}=setup(entries);assert.equal(await load(args(db)),'secret');assert.equal(reads.length,2);});
test('private creator scene',async()=>{const {db}=setup(entries);assert.equal(await load(args(db,{source:'private_characters'})),'private');});
for(const [name,changes] of [['other owner',{room:{...room,userId:'x'}}],['other character',{room:{...room,characterId:'x'}}],['custom scene',{room:{...room,activeSceneType:'custom'}}],['ended scene',{room:{...room,activeSceneType:''}}],['bad id',{room:{...room,activeSceneId:'../s'}}],['draft preview',{source:'draft_preview'}]])test(name,async()=>{const {db,reads}=setup(entries);assert.equal(await load(args(db,changes)),'');assert.equal(reads.length,0);});
test('legacy no background',async()=>{const {db}=setup({[publicPath+'/scenes/s']:{}});assert.equal(await load(args(db)),'');});
test('deleted scene never reads into prompt',async()=>{const {db}=setup({[publicPath+'/scene_backgrounds/s']:{background:'orphan'}});assert.equal(await load(args(db)),'');});
test('limit unicode',async()=>{const {db}=setup({...entries,[publicPath+'/scene_backgrounds/s']:{background:'🦋'.repeat(6001)}});assert.equal(Array.from(await load(args(db))).length,6000);});
