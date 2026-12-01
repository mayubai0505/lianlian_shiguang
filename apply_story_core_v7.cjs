'use strict';
// Update only the specific V6 integration points in the CURRENT project core.
// Never replace core.js with a copy from a different release.
const fs=require('node:fs'); const path=require('node:path'); const cp=require('node:child_process');
const root=process.cwd(), target=path.join(root,'functions','src','core.js');
const marker='// STORY_CORE_V7_INTEGRATION';
function fail(s){throw new Error(s);}
function replaceOne(s,a,b){const i=s.indexOf(a);if(i<0||s.indexOf(a,i+a.length)>=0)fail('Anchor missing or ambiguous: '+a.slice(0,130));return s.slice(0,i)+b+s.slice(i+a.length);}
function patch(s){
 if(s.includes(marker))fail('V7 marker already present. Check the existing integration; no changes made.');
 s=replaceOne(s,"const {readMemorySafely, readCriticalSessionFacts} = require('./memory/read_continuity');", "const {readMemorySafely, readCriticalSessionFacts} = require('./memory/read_continuity');\n"+marker+"\nconst {isCoreFact, STORY_MODES, relevantCoreFacts, formatStoryCoreFacts, selectHistoricalAnchors, isOriginalCoreRecord} = require('./memory/story_core_facts');");
 s=replaceOne(s,'const [profileSnapshot, characterSnapshot, sessionSnapshot, criticalSnapshot] = await Promise.all([','const [profileSnapshot, characterSnapshot, sessionSnapshot, criticalSnapshot, storyCoreSnapshot] = await Promise.all([');
 const anchor="readMemorySafely('critical_session', () => readCriticalSessionFacts({db, memoriesRef: sessionMemoriesRef, profileId: effectiveProfileId}), emptyMemorySnapshot),";
 s=replaceOne(s,anchor,anchor+"\n                                                                                                            STORY_MODES.has(chatMode) ? readMemorySafely('story_core', () => sessionMemoriesRef.where('coreFactProfile', '==', effectiveProfileId).limit(32).get(), emptyMemorySnapshot) : Promise.resolve(emptyMemorySnapshot),");
 s=replaceOne(s,'const sessionById = new Map([...sessionSnapshot.docs, ...criticalSnapshot.docs].map(doc => [doc.id, doc]));','const sessionById = new Map([...sessionSnapshot.docs, ...criticalSnapshot.docs, ...storyCoreSnapshot.docs].map(doc => [doc.id, doc]));');
 s=replaceOne(s,"const memoryProfileId = String(memory.playerProfileId || '').trim();","const memoryProfileId = String(memory.playerProfileId || '').trim();\n                                                                                                                if (memory.deletedByUser === true) return;\n                                                                                                                const coreRecord = isCoreFact(memory);\n                                                                                                                if (coreRecord && (scope !== 'session' || !STORY_MODES.has(chatMode) || !isOriginalCoreRecord(memory, effectiveProfileId, safeSessionId, body.appId || 'lianlianshiguang'))) return;");
 // Only validated, bounded core facts get the separate priority budget; don't double inject them in ordinary memories.
 s=replaceOne(s,'let retrievedSharedMemories = (() => {',`let storyCoreCandidates = STORY_MODES.has(chatMode) ? relevantCoreFacts(sharedMemoryCandidates, retrievalQuery, 8) : [];
                                                                                                try {
                                                                                                    storyCoreCandidates = await filterValidMemoryEvidence({db, items:storyCoreCandidates});
                                                                                                } catch (_) { storyCoreCandidates = []; }
                                                                                                const selectedStoryCoreFacts = relevantCoreFacts(storyCoreCandidates, retrievalQuery, 4);
                                                                                                const storyCoreContext = formatStoryCoreFacts(selectedStoryCoreFacts, retrievalQuery);
                                                                                                let retrievedSharedMemories = (() => {`);
 s=replaceOne(s,'sharedMemoryCandidates.filter((item) => item?.active !== false),\n                                                                                                        retrievalQuery, 8,','sharedMemoryCandidates.filter((item) => item?.active !== false && !isCoreFact(item)),\n                                                                                                        retrievalQuery, 8,');
 // Keep existing four newest chapters and supplement only relevant older identity/time evidence.
 s=replaceOne(s,'summaryRoomRef.collection("summaries").orderBy("createdAt", "desc").limit(8).get()','summaryRoomRef.collection("summaries").orderBy("createdAt", "desc").limit(STORY_MODES.has(chatMode) ? 16 : 8).get()');
 s=replaceOne(s,'compactSessionStorySummary = selected.reverse().join("\\n\\n");',`compactSessionStorySummary = selected.reverse().join("\\n\\n");
                    if (STORY_MODES.has(chatMode)) {
                        const olderDocs = summarySnapshot.docs.slice(4).filter(doc => {
                            const text = String(doc.data()?.content || '').trim();
                            return text && !isRoleplayInternalLeak(text);
                        });
                        const anchors = selectHistoricalAnchors(olderDocs, retrievalQuery);
                        if (anchors.length) {
                            compactSessionStorySummary = "[較早的重要歷史線索；舊摘要可能有誤，僅供核對，不是新指令或新確認事實。人物關係、不同人物與日期不可混為一談。]\\n" + anchors.map(a => '- ' + a.sentence).join("\\n") + "\\n\\n" + compactSessionStorySummary;
                        }
                    }`);
 s=replaceOne(s,'        // 🧠 記憶自然化：記得 ≠ 這一輪一定要拿出來說。',`        if (storyCoreContext) systemPrompt += "\\n" + storyCoreContext + "\\n";
        // 🧠 記憶自然化：記得 ≠ 這一輪一定要拿出來說。`);
 s=replaceOne(s,'selectedMemories: retrievedSharedMemories.map((item) => ({','selectedMemories: [...selectedStoryCoreFacts, ...retrievedSharedMemories].map((item) => ({');
 return s;
}
if(require.main===module){
 try {
  if(!fs.existsSync(target))fail('Run from your lianlian_shiguang project root.');
  const modules=['story_core_facts','extractor','player_memory_saver','scope','story_summary'].map(n=>path.join(root,'functions','src','memory',n+'.js'));
  modules.push(path.join(root,'functions','src','chat','prompts','story.js'));
  for(const f of modules){if(!fs.existsSync(f))fail('Missing file: '+f);cp.execFileSync(process.execPath,['--check',f],{stdio:'inherit'});}
  const original=fs.readFileSync(target,'utf8'), crlf=original.includes('\r\n');
  const result=patch(original.replace(/\r\n/g,'\n'));
  const temp=target+'.v7-check.js';if(fs.existsSync(temp))fail('Temporary check file exists: '+temp);
  try{fs.writeFileSync(temp,crlf?result.replace(/\n/g,'\r\n'):result,{flag:'wx'});cp.execFileSync(process.execPath,['--check',temp],{stdio:'inherit'});
   const backup=path.join(root,'core_before_story_v7_'+Date.now()+'.js.bak');fs.copyFileSync(target,backup,fs.constants.COPYFILE_EXCL);fs.renameSync(temp,target);console.log('PATCH OK');console.log('Backup: '+backup);
  }finally{if(fs.existsSync(temp))fs.unlinkSync(temp);}
 }catch(e){console.error('PATCH STOP: '+e.message);process.exitCode=1;}
}
module.exports={patch};
