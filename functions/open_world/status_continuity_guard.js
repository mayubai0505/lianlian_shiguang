'use strict';
// Display continuity, not a game ledger. Only existing, uniquely matched,
// clearly public scalar rows are eligible; unknown/free-form rows stay AI-owned.
const ROW=/^([ \t]*([^：:\n]{1,48})[：:][ \t]*)([^\n]*)$/u;
const key=s=>String(s||'').normalize('NFKC').trim().replace(/^[*•-]\s+/u,'').replace(/[\s\uFE0E\uFE0F]/gu,'');
const semantic=s=>String(s||'').normalize('NFKC').replace(/^[\s\p{Extended_Pictographic}\p{Emoji_Presentation}\uFE0F\u200D*•\-]+/u,'').trim();
const CLOCK_OR_FINANCE=/(?:日期|時間|时[间刻辰]|時[刻辰]|時鐘|日曆|紀元|年齡|年龄|年紀|天數|日數|第.{0,3}天|倒[數数]|剩[餘余下]|距離|^距|金錢|金钱|銀兩|银两|私[庫库]|錢包|钱包|荷包|錢袋|钱袋|餘額|余额|存款|現金|现金|金幣|金币|銅錢|铜钱|元寶|元宝|財產|财产|資金|资金|貨幣|货币|結餘|结余|資產|资产|銀票|银票|花花|\b(?:date|time|clock|countdown|money|balance|currency)\b)/iu;
const DYNAMIC=/(?:心聲|心声|心情|情緒|情绪|想法|內心|内心|感受|動作|动作|天氣|天气|表情|姿勢|姿势|服裝|服装|穿著|衣著|目前狀態|當前狀態|当前状态|處境|处境|場景描述|\b(?:mood|thought|weather|action|outfit)\b)/iu;
const AUTOMATIC=/(?:每(?:一)?(?:輪|轮|回合|次|分鐘|分钟|小時|小时|日|天)[^。；;\n]{0,30}(?:增加|減少|减少|扣除|恢復|恢复|消耗|累積|累积|增長|增长|衰減|衰减|[+＋−-]\s*\d)|隨(?:著)?時間|随(?:着)?时间|自然(?:恢復|回復|消耗|增長|衰減)|自動(?:增|減|恢复|恢復|消耗|累積|扣|變化)|自动(?:增|减|恢复|消耗|累积|扣|变化)|\b(?:per turn|every turn|automatically|per day)\b)/iu;
const PERSISTENT=/(?:持續性|持续性|持久|累積|累积|永久|維持原值|维持原值|保持不變|保持不变|無事件不變|无事件不变|只有.{0,36}(?:才|才能)(?:改變|变动|更新|變更)|\b(?:persistent|cumulative|unchanged)\b)/iu;
const RANK=/(?:位分|官階|官阶|爵位|軍銜|军衔|職位|职位|職階|职阶|身[分份]|頭銜|头衔|階級|阶级|職業|职业|種族|种族|等級|等级|段位|境界|修為|修为|\b(?:rank|level|class|title)\b)/iu;
const SCORE=/(?:聲望|声望|名望|好感|信任|親密度|亲密度|友好度|忠誠|忠诚|經驗|经验|積分|积分|點數|点数|進度|进度|成就|數量|数量|存量|庫存|库存|生命值|血量|體力|体力|耐力|飢餓|饥饿|饱食|飽食|魔力|法力|靈力|灵力|能量|水分|口渴|飽水|饱水|\b(?:score|xp|reputation|affinity|progress|hp|mana|stamina|inventory)\b)/iu;
const RELATION=/(?:關係|关系|婚姻|陣營|阵营|所屬|所属|\b(?:relationship|faction)\b)/iu;
const ITEM=/(?:背包|道具|物品|裝備|装备|線索|线索|收藏|\b(?:items|equipment|clues)\b)/iu;
const LOCATION=/(?:地點|地点|所在地|所在位置|居所|住所|住處|住处|\b(?:location|residence)\b)/iu;
const EVENT=/(?:增加|減少|减少|提升|下降|上升|降低|扣除|獲得|获得|失去|恢復|恢复|消耗|完成|達成|达成|解鎖|解锁|升級|升级|突破|變成|变成|改為|改为|變更|变更|調整|调整|晉升|晋升|降為|降为|冊封|册封|封.{0,12}[為为]|升為|升为|貶為|贬为|授予|撤職|撤职|轉職|转职|登基|繼位|继位|任命|解除|結為|结为|加入|退出|抵達|抵达|到達|到达|走入|踏入|返回|入住|轉移至|转移至|傳送至|传送至|前往|搬到|搬入|遷至|迁至|進入|进入|離開|离开|走進|走进|走到|回到|來到|来到|移至|移動|移动|收下|交付|丟棄|丢弃|拾起|裝備|装备|受傷|受伤|治療|治疗|進食|进食|休息|戰鬥|战斗|\b(?:gain|lose|increase|decrease|promote|arrive|move|equip|complete|recover)\w*\b)/iu;
const RANK_EVENT=/(?:冊封|册封|封.{0,12}[為为]|晉升|晋升|升為|升为|降為|降为|貶為|贬为|任命|授予|撤職|撤职|轉職|转职|突破|升級|升级|登基|繼位|继位)/u;
const MOVE=/(?:抵達|抵达|到達|到达|走進|走进|走入|走到|踏入|進入|进入|回到|返回|來到|来到|搬入|搬到|遷至|迁至|入住|移至|轉移至|转移至|傳送至|传送至)/u;
const NEGATIVE=/(?:如果|假如|假設|假设|假若|倘若|要是|可能|也許|也许|或許|或许|應該|应该|或可|也可|或會|或会|打算|計畫|计划|預計|预计|準備|准备|希望|想要|想著|想象|想像|夢見|梦见|回憶|回忆|曾經|曾经|以前|上次|當年|当年|昨天|明天|未來|未来|尚未|還沒|还没|沒有|没有|不會|不会|不能|不曾|並未|并未|未曾|拒絕|拒绝|聽說|听说|傳聞|传闻|\?|？)/u;
const UNKNOWN=/^(?:[（(]?\s*(?:未確認|未确认|未知|不明|未能確認|本輪狀態未能確認|本轮状态未能确认|尚未設定|尚未设定|未設定|未设定|待更新|待確認|待确认|無資料|无资料|無法判斷|无法判断|暫未確認|尚未確認|未顯示|未显示|N\/?A|null|undefined|[-—…?？]+)\s*[）)]?)$/iu;
const UNSAFE=/(?:系統提示|系统提示|隱藏篇章|隐藏篇章|內部提示|内部提示|reasoning_content|userRequestSummary|[{}<>]|請系統|请系统)/iu;
const SCORE_UP=/(?:增加|提升|上升|獲得|获得|恢復|恢复|增長|增长|提高|加[了上]?|\+|＋)/u;
const SCORE_DOWN=/(?:減少|减少|下降|降低|扣除|失去|消耗|減[了去]?|减[了去]?|扣[了去]?|−)/u;
const SCALAR=/^[\s\p{L}\p{N}＋+\-−.,，、%％/／☆★♡♥❤・·（）()~～:：]+$/u;
const NUMERIC=/^[+\-−]?\d+(?:[.,]\d+)*(?:\s*[/／]\s*\d+(?:[.,]\d+)*)?\s*(?:[%％]|[\p{Script=Han}A-Za-z]{0,8})$/u;
function rows(text) {
  const lines=String(text||'').replace(/\r\n?/gu,'\n').split('\n');
  const map=new Map();
  lines.forEach((line,index)=>{const m=line.match(ROW);if(!m)return;
    const id=key(m[2]); if(!id)return;
    if(map.has(id)){map.set(id,null);return;}
    // Do not rewrite a multiline section, even if its first line looks scalar.
    const following=lines[index+1]?.trim()||'';
    const multiline=Boolean(following&&!ROW.test(following)&&!/^[-─━—=_*]+$/u.test(following)&&!/^【[^】]+】$/u.test(following));
    map.set(id,{index,prefix:m[1],label:m[2],value:m[3].trim(),multiline});
  });
  return {lines,map};
}
function classify(label,instruction) {
  const s=semantic(label);
  if(!s||CLOCK_OR_FINANCE.test(s)||DYNAMIC.test(s)||AUTOMATIC.test(instruction))return '';
  if(LOCATION.test(s))return 'location';
  if(RANK.test(s))return 'rank';
  if(SCORE.test(s))return 'score';
  if(RELATION.test(s))return 'relation';
  if(ITEM.test(s))return 'item';
  if(PERSISTENT.test(instruction))return 'custom';
  if(/(?:初始值|起始值|初始數值|起始數值|累積值|累积值|數值|数值)/u.test(instruction))return 'declaredNumeric';
  return '';
}
function safeValue(value) {
  return Boolean(value&&value.length<=80&&!UNKNOWN.test(value)&&!UNSAFE.test(value)&&SCALAR.test(value));
}
function clauses(text) {
  return (String(text||'').slice(0,18000).match(/[^\n。！？!?；;]+[。！？!?；;]?/gu)||[])
    .map(s=>s.trim()).filter(s=>s&&!NEGATIVE.test(s)&&!/(?:嗎|吗|麼|么|是否|能否|可否|要不要)[。！？!?；;）)\s]*$/u.test(s));
}
function containsValue(clause,value) {
  if(!value||value.length>80)return false;
  if(/^\d+(?:\.\d+)?$/u.test(value))return new RegExp('(?:^|[^\\d.])'+value.replace('.', '\\.')+'(?![\\d.])','u').test(clause);
  return value.length>=2&&clause.includes(value);
}
function scoreNumber(value) {
  const match=String(value||'').normalize('NFKC').replace(/[,，]/gu,'').replace(/−/gu,'-').match(/^([+-]?\d+(?:\.\d+)?)(?:\s*[/／]\s*\d+(?:\.\d+)*)?\s*([%％]|[\p{Script=Han}A-Za-z]{0,8})$/u);
  return match?Number(match[1]):null;
}
const escaped=s=>s.replace(/[.*+?^${}()|[\]\\]/g,'\\$&');
function explicitScoreDelta(clause,name) {
  const field=escaped(name);
  const up='(?:增加|提升|上升|提高|獲得|获得|恢復|恢复|加(?:了|上)?|[+＋])';
  const down='(?:減少|减少|下降|降低|扣除|消耗|失去|減(?:了|去)?|减(?:了|去)?|扣(?:了|去)?|[−-])';
  const number='\\s*(\\d+(?:\\.\\d+)?)(?![\\d.])';
  const patterns=[
    [1,new RegExp(field+'\\s*'+up+number,'u')],[-1,new RegExp(field+'\\s*'+down+number,'u')],
    [1,new RegExp(up+number+'\\s*(?:點|点|分|%|％)?\\s*(?:的)?\\s*'+field,'u')],
    [-1,new RegExp(down+number+'\\s*(?:點|点|分|%|％)?\\s*(?:的)?\\s*'+field,'u')],
  ];
  // “提升至50” is an absolute result, not an increment of 50.
  for(const [sign,pattern] of patterns){const m=clause.match(pattern);if(m)return sign*Number(m[1]);}
  return null;
}
function relatedPhysicalEvent(name,clause,old,next) {
  const a=scoreNumber(old),b=scoreNumber(next);
  if(a===null||b===null||a===b)return false;
  const up=b>a;
  if(/(?:生命值|血量|\bhp\b)/iu.test(name))return up?/(?:治療|治疗|療傷|疗伤|痊癒|痊愈|止血|回復|恢复|恢復)/u.test(clause):/(?:受傷|受伤|中毒|流血|遭受.{0,12}(?:攻擊|攻击)|被.{0,18}(?:擊中|击中|刺傷|刺伤)|重傷|重伤)/u.test(clause);
  if(/(?:體力|体力|耐力|能量|\bstamina\b)/iu.test(name))return up?/(?:休息|睡醒|睡了一|補充體力|补充体力|恢復|恢复)/u.test(clause):/(?:奔跑|衝刺|冲刺|戰鬥|战斗|攀爬|搬運|搬运|訓練|训练|體力消耗|体力消耗)/u.test(clause);
  if(/(?:飢餓|饥饿|飽食|饱食)/u.test(name))return /(?:吃下|吃完|用餐|進食|进食|喝下)/u.test(clause)&&(/飢餓|饥饿/u.test(name)?!up:up);
  if(/(?:水分|口渴|飽水|饱水)/u.test(name))return /(?:喝水|喝下|飲水|饮水|喝了.{0,8}水)/u.test(clause)&&(/口渴/u.test(name)?!up:up);
  return false;
}
function supportedChange({type,label,old,next,evidence,instruction}) {
  const name=semantic(label);
  const labelMention=c=>name.length>=2&&c.includes(name);
  // A completed time skip is not a universal permission to reroll stats.
  // Only fields whose creator explicitly ties them to elapsed time are exempt
  // from this guard (classify already skips those); otherwise require an event.
  // A stated delta beats an unrelated event cue. Enforce arithmetic only
  // when exactly one unambiguous number is stated for this field in the turn.
  if(type==='score'||type==='declaredNumeric'){
    const deltas=[...new Set(evidence)].filter(labelMention).map(c=>explicitScoreDelta(c,name)).filter(v=>v!==null);
    const a=scoreNumber(old),b=scoreNumber(next);
    if(deltas.length===1&&a!==null&&b!==null)return Math.abs(b-a-deltas[0])<1e-8;
  }
  for(const c of evidence){
    if(type==='score'&&relatedPhysicalEvent(name,c,old,next))return true;
    if(!EVENT.test(c))continue;
    if(type==='location'){
      if(MOVE.test(c)&&containsValue(c,next))return true;
      continue;
    }
    if(type==='rank'&&RANK_EVENT.test(c)&&containsValue(c,next))return true;
    // The change should refer to the same field or explicitly state the new
    // value alongside a completed transition. Generic activity is not enough.
    if(labelMention(c)){
      if(type==='score'||type==='declaredNumeric'){
        const a=scoreNumber(old),b=scoreNumber(next);
        const up=SCORE_UP.test(c),down=SCORE_DOWN.test(c);
        if(a!==null&&b!==null&&(up&&!down&&b<a||down&&!up&&b>a))continue;
        const field=escaped(name);
        const change='(?:增加|減少|减少|提升|下降|上升|降低|扣除|獲得|获得|恢復|恢复|消耗|失去|改為|改为|變為|变为|調整|调整|歸零|归零|重置|完成)';
        // Require the event verb near the actual field, not merely anywhere
        // in the same sentence (e.g. “看著聲望，走進房間”).
        if(new RegExp(field+'[^，,。；;]{0,12}'+change+'|'+change+'[^，,。；;]{0,12}'+field,'u').test(c))return true;
        continue;
      }
      if(type==='rank'&&!/(?:任命|冊封|册封|晉升|晋升|降為|降为|升為|升为|改為|改为|變更|变更|突破|升級|升级)/u.test(c))continue;
      if(type==='relation'&&!/(?:結為|结为|解除|加入|退出|分手|結婚|结婚|離婚|离婚|改為|改为|變為|变为|變更|变更)/u.test(c))continue;
      return true;
    }
    if(type==='item'&&containsValue(c,next)&&/(?:獲得|获得|收下|拾起|交付|丟棄|丢弃|裝備|装备|失去)/u.test(c))return true;
    if((type==='rank'||type==='relation')&&containsValue(c,next)&&/(?:變成|变成|改為|改为|結為|结为|加入|退出|解除|任命)/u.test(c))return true;
  }
  return false;
}
function protectCreatorContinuity({template,publicLabels,current,previous,playerMessage='',segments=[]}) {
  const unchanged={status:String(current||''),restored:0,eligible:0,allowed:0};
  if(!current||!previous||!Array.isArray(publicLabels)||!publicLabels.length)return unchanged;
  const permitted=new Set(publicLabels.map(key));
  const defs=rows(template).map, before=rows(previous).map, now=rows(current);
  segments=Array.isArray(segments)?segments:[];
  const evidence=[...clauses(String(playerMessage||'').replace(/「[^」]*」|『[^』]*』|“[^”]*”|"[^"\n]*"/gu,'')),...segments.filter(s=>s?.kind==='narrator'&&!s?.isStatusBar).flatMap(s=>clauses(String(s.text||'').replace(/「[^」]*」|『[^』]*』|“[^”]*”|"[^"\n]*"/gu,''))),...segments.filter(s=>s?.kind==='npc'&&!s?.isStatusBar).flatMap(s=>clauses(s.text))];
  let restored=0,eligible=0,allowed=0;
  for(const [id,cur] of now.map){
    const def=defs.get(id),old=before.get(id);
    if(!permitted.has(id)||!def||!old||!cur||cur.multiline||old.multiline)continue;
    const type=classify(cur.label,def.value);
    const unresolved=!cur.value||UNKNOWN.test(cur.value);
    if(!type||!safeValue(old.value)||(!unresolved&&!safeValue(cur.value))||old.value===cur.value)continue;
    // Ambiguous descriptive score text is intentionally left to the writer.
    if((type==='score'||type==='declaredNumeric')&&(!NUMERIC.test(old.value)||(!unresolved&&!NUMERIC.test(cur.value))))continue;
    // Complex inventory prose/lists are not reliably scalar; don't freeze them.
    if(type==='item'&&(/[、,，/／]/u.test(old.value)||/[、,，/／]/u.test(cur.value)))continue;
    eligible++;
    if(supportedChange({type,label:cur.label,old:old.value,next:cur.value,evidence,instruction:def.value})){allowed++;continue;}
    now.lines[cur.index]=cur.prefix+old.value;restored++;
  }
  return {status:now.lines.join('\n'),restored,eligible,allowed};
}
// Use the actual prior message, not the response being replaced. No scanning
// past a missing prior state: an older state could be stale or no longer visible.
function publicCreatorSnapshot(status,publicLabels=[]) {
  if(!publicLabels.length)return '';
  const permitted=new Set(publicLabels.map(key));
  const parsed=rows(String(status||'').slice(0,10000));
  return [...parsed.map].filter(([id,row])=>permitted.has(id)&&row&&!row.multiline&&safeValue(row.value))
    .map(([,row])=>row.prefix+row.value).join('\n');
}
function priorRegenerationStatus(chronologicalDocs,targetId,templateHash,publicLabels=[],legacyExcludedLabels=[]) {
  const target=chronologicalDocs.findIndex(d=>d.id===targetId);
  if(target<0)return '';
  const prior=chronologicalDocs.slice(0,target).reverse().find(d=>d.data()?.sender==='ai');
  if(!prior)return '';
  const data=prior.data()||{};
  if(data.creatorStatusTemplateHash&&data.creatorStatusTemplateHash!==templateHash)return '';
  // New messages store only the public, creator-only scalar snapshot; an
  // empty snapshot is intentional and must not fall through to player rows.
  if(Object.hasOwn(data,'creatorStatusContinuity'))return publicCreatorSnapshot(data.creatorStatusContinuity,publicLabels);
  const visible=(Array.isArray(data.segments)?data.segments:[]).filter(s=>s?.isStatusBar===true);
  if(visible.length!==1||!publicLabels.length)return '';
  const excluded=new Set(legacyExcludedLabels.map(key));
  // Legacy combined display can contain overlapping player-selected labels.
  // Skip ambiguous ones instead of interpreting player status as creator state.
  return publicCreatorSnapshot(visible[0].text,publicLabels.filter(label=>!excluded.has(key(label))));
}
module.exports={protectCreatorContinuity,priorRegenerationStatus,publicCreatorSnapshot};
