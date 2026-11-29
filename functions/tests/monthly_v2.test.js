'use strict';
const test=require('node:test'), assert=require('node:assert/strict');
const {purchaseBenefits,extendMembership,membershipAt}=require('../src/payments/purchase_benefits');
const {monthlyDailyEligible,taskRewardAmount,TASKS}=require('../src/rewards/heartbeat_tasks');
const day=86400000, t=Date.parse('2026-12-02T00:00:00Z');
const date=n=>new Date(n), hist=['com.lianlian.points_90'];
const user={purchaseHistory:hist,monthlySubEndDate:date(t+30*day).toISOString(),monthlyMembershipPeriods:[{start:t,end:t+30*day}]};
const calc=(u,at=t+day,now=at,base=90,monthly=false)=>purchaseBenefits({user:u,base,monthly,productId:monthly?"com_lianlian_monthly_card_250":"com.lianlian.points_90",purchaseTimeMs:at,current:date(now)});
test('member repeat: floor each 5 percent',()=>{for(let i=0;i<3;i++)assert.equal(calc(user).amount,94)});
test('nonmember repeat',()=>assert.equal(calc({purchaseHistory:hist}).amount,90));
test('first + member 20 and 5',()=>assert.equal(calc({...user,purchaseHistory:[]}).amount,112));
test('first before cutover',()=>assert.equal(calc({},t-3*day).amount,180));
test('first after cutover',()=>assert.equal(calc({}).amount,108));
test('monthly never bonus',()=>assert.equal(calc(user,t+day,t+day,250,true).amount,250));
test('verified purchase during expired membership receives 5 percent',()=>assert.equal(calc(user,t+day,t+35*day).amount,94));
test('purchase before new membership does not receive 5 percent',()=>assert.equal(calc(user,t-day,t+day).amount,90));
test('expired at exact boundary',()=>assert.equal(calc(user,t+30*day).amount,90));
test('legacy late order is marked for review',()=>assert.equal(calc({purchaseHistory:hist,monthlySubEndDate:user.monthlySubEndDate},t+day,t+35*day).memberBonusReview,true));
test('legacy immediate current member',()=>assert.equal(calc({purchaseHistory:hist,monthlySubEndDate:user.monthlySubEndDate}).amount,94));
test('new card records activation',()=>{const p=extendMembership({},date(t));assert.equal(p.end,t+30*day);assert.deepEqual(p.periods,[{start:t,end:t+30*day}]);});
test('renewal extends continuous period',()=>{const p=extendMembership(user,date(t+day));assert.equal(p.end,t+60*day);assert.deepEqual(p.periods,[{start:t,end:t+60*day}]);});
test('renewal after expiry keeps gap',()=>{const p=extendMembership(user,date(t+35*day));assert.equal(p.periods.length,2);assert.equal(membershipAt({...user,monthlyMembershipPeriods:p.periods,monthlySubEndDate:date(p.end).toISOString()},t+32*day,date(t+40*day)).member,false);});
test('daily 30, standard 5',()=>{assert.equal(TASKS.monthlyCardClaimed.amount,30);assert.equal(TASKS.dailyChatClaimed.amount,5);});
test('30 claim dates not 31',()=>{let n=0;for(let i=0;i<=30;i++)if(monthlyDailyEligible(date(t+30*day),date(t+i*day)))n++;assert.equal(n,30);});
const {recordAppleRefund}=require('../src/payments/apple_refund_notifications');
test('refund review is idempotent and does not debit user',async()=>{
  const data=new Map(), writes=[];
  const db={collection:c=>({doc:id=>`${c}/${id}`}),runTransaction:async cb=>cb({get:async ref=>({exists:data.has(ref),data:()=>data.get(ref)}),create:(ref,row)=>{assert(!data.has(ref));data.set(ref,row);writes.push(ref)}})};
  const args={db,FieldValue:{serverTimestamp:()=>t},transaction:{transactionId:'123',environment:'Production',productId:'com_lianlian_monthly_card_250',revocationDate:t},notificationType:'REFUND'};
  await recordAppleRefund(args);await recordAppleRefund(args);assert.equal(writes.length,1);assert(writes[0].startsWith('iap_payment_review/refund_apple_'));
});
test('non-refund notification ignored',async()=>{assert.equal(await recordAppleRefund({notificationType:'TEST',transaction:{}}),false)});

const cutoff=Date.parse('2026-11-30T16:00:00Z');
const buy=(history,at,sku='com.lianlian.points_90',member=false,preview=false)=>purchaseBenefits({base:90,monthly:false,productId:sku,user:{purchaseHistory:history,...(member?{monthlySubEndDate:date(at+day).toISOString(),monthlyMembershipPeriods:[{start:at-day,end:at+day}]}:{})},purchaseTimeMs:at,current:date(at),preview});
test('before cutover different SKU still gets double',()=>assert.equal(buy(['com.lianlian.points_215'],cutoff-1).amount,180));
test('before cutover same SKU no second double',()=>assert.equal(buy(hist,cutoff-1).amount,90));
test('at cutoff different SKU still gets 20',()=>assert.equal(buy(['com.lianlian.points_215'],cutoff).amount,108));
test('at cutoff same SKU never resets first purchase',()=>assert.equal(buy(hist,cutoff).amount,90));
test('at cutoff only monthly card history still eligible',()=>assert.equal(buy(['com_lianlian_monthly_card_250'],cutoff).amount,108));
test('before cutover member receives double only',()=>{const r=buy([],cutoff-1,undefined,true);assert.equal(r.amount,180);assert.equal(r.bonusPercent,100);});
test('at cutoff first 20 plus member five',()=>{const r=buy([],cutoff,undefined,true);assert.equal(r.amount,112);assert.equal(r.bonusPercent,25);});
test('at cutoff repeat member five',()=>assert.equal(buy(hist,cutoff,undefined,true).amount,94));
test('sandbox preview uses per-SKU 20 rule',()=>assert.equal(buy(['com.lianlian.points_215'],cutoff-1,undefined,false,true).amount,108));
test('verified pre-cutoff purchase fulfilled later uses double',()=>assert.equal(calc({purchaseHistory:['com.lianlian.points_215']},cutoff-1,cutoff+day).amount,180));

test('monthly daily switches exactly at Taipei midnight',()=>{assert.equal(taskRewardAmount('monthlyCardClaimed',date(cutoff-1)),10);assert.equal(taskRewardAmount('monthlyCardClaimed',date(cutoff)),30);assert.equal(taskRewardAmount('dailyChatClaimed',date(cutoff)),5);});
test('pre-launch member repeat no five',()=>assert.equal(buy(hist,cutoff-1,undefined,true).amount,90));
test('pre-launch delayed member order no five or review',()=>{const r=calc({...user,monthlyMembershipPeriods:[{start:cutoff-day,end:cutoff+day}]},cutoff-1,cutoff+day);assert.equal(r.memberBonusPercent,0);assert.equal(r.memberBonusReview,false);});
test('old daily benefit on expiry date before cutoff',()=>assert.equal(monthlyDailyEligible(date(cutoff-1),date(cutoff-3600000)),true));
test('no monthly gift before launch even if purchased',async()=>{const {prepareMonthlyGift}=require('../src/notifications/collectible_gifts');const plan=await prepareMonthlyGift({db:null,tx:null,userRef:null,user:{},purchased:true,now:date(cutoff-1)});assert.equal(typeof plan,'function');plan();});

const {previewFlags,readPreviewFlags,createMonthlyPreviewHandler}=require('../src/payments/monthly_preview');
const flag={enabled:true,monthlyV2Preview:true};
test('preview requires both explicit admin flags',()=>{
  assert.deepEqual(previewFlags(flag,cutoff-1),{monthly:true,firstPurchase:false});
  for(const v of [null,{monthlyV2Preview:true},{enabled:true,monthlyV2Preview:'true'},{enabled:false,monthlyV2Preview:true}])assert.equal(previewFlags(v,cutoff-1).monthly,false);
});
test('preview expires at launch and old first preview remains separate',()=>{
  assert.deepEqual(previewFlags(flag,cutoff),{monthly:false,firstPurchase:false});
  assert.deepEqual(previewFlags({enabled:true,firstPurchasePreview:true},cutoff-1),{monthly:false,firstPurchase:true});
});
test('sandbox member first preview gets 112 and repeat 94 without changing purchase time',()=>{
  const at=cutoff-1;const u={monthlySubEndDate:date(at+day).toISOString(),monthlyMembershipPeriods:[{start:at-day,end:at+day}]};
  const args={base:90,monthly:false,productId:'com.lianlian.points_90',purchaseTimeMs:at,current:date(at),preview:true,monthlyPreview:true};
  assert.equal(purchaseBenefits({...args,user:u}).amount,112);
  assert.equal(purchaseBenefits({...args,user:{...u,purchaseHistory:hist}}).amount,94);
  assert.equal(purchaseBenefits({...args,user:u,preview:false,monthlyPreview:false}).amount,180);
});
test('preview daily award 30 only for monthly task',()=>{
  assert.equal(taskRewardAmount('monthlyCardClaimed',date(cutoff-1),true),30);
  assert.equal(taskRewardAmount('dailyChatClaimed',date(cutoff-1),true),5);
  assert.equal(taskRewardAmount('monthlyCardClaimed',date(cutoff-1),false),10);
});
test('allowlist uses authenticated UID not request data',async()=>{
  let seen; const db={collection:c=>({doc:uid=>({get:async()=>{seen=[c,uid];return {exists:true,data:()=>flag}}})})};
  // Inject explicit prelaunch time for deterministic helper test.
  assert.equal((await readPreviewFlags({db,uid:'tester',now:cutoff-1})).monthly,true);
  assert.deepEqual(seen,['iap_sandbox_testers','tester']);
  const f=createMonthlyPreviewHandler({db,HttpsError:Error});
  await assert.rejects(f({data:{uid:'tester',monthlyV2Preview:true}}));
});

test('independent preview flags in all four combinations',()=>{
  for(const monthly of [false,true]) for(const firstPurchase of [false,true])
    assert.deepEqual(previewFlags({enabled:true,monthlyV2Preview:monthly,firstPurchasePreview:firstPurchase},cutoff-1),{monthly,firstPurchase});
});
test('780 and 1030 first purchase with prior different SKU and member preview',()=>{
  const at=cutoff-1; const u={purchaseHistory:hist,monthlySubEndDate:date(at+day).toISOString(),monthlyMembershipPeriods:[{start:at-day,end:at+day}]};
  for(const [base,first20,first100,repeat] of [[780,975,1599,819],[1030,1287,2111,1081]]){
    const productId=`com.lianlian.points_${base}`;
    const a={base,monthly:false,productId,purchaseTimeMs:at,current:date(at),monthlyPreview:true,user:u};
    assert.equal(purchaseBenefits({...a,preview:true}).amount,first20);
    assert.equal(purchaseBenefits({...a,preview:false}).amount,first100);
    assert.equal(purchaseBenefits({...a,preview:true,user:{...u,purchaseHistory:[...hist,productId]}}).amount,repeat);
  }
});

test('heartbeat parallel reads retain preview grant and duplicate protection',async()=>{
  const {createHeartbeatTaskClaimHandler}=require('../src/rewards/heartbeat_tasks');
  const at=cutoff-3600000, now=()=>date(at);
  const rows=new Map([
    ['users/tester',{flowerPoints:100,lastTasksResetDate:date(at),dailyTasks:{monthlyCardClaimed:false},monthlySubEndDate:date(at+day)}],
    ['iap_sandbox_testers/tester',{enabled:true,monthlyV2Preview:true,firstPurchasePreview:false}],
  ]);
  const ref=path=>({path,collection:name=>({doc:id=>ref(`${path}/${name}/${id}`)})});
  let writes=0;
  const db={collection:name=>({doc:id=>ref(`${name}/${id}`)}),runTransaction:async fn=>fn({
    get:async r=>({exists:rows.has(r.path),data:()=>rows.get(r.path)}),
    update:(r,fields)=>{const u=rows.get(r.path);u.flowerPoints+=fields.flowerPoints;u.dailyTasks.monthlyCardClaimed=fields['dailyTasks.monthlyCardClaimed'];writes++;},
    create:(r,value)=>{assert(!rows.has(r.path));rows.set(r.path,value);writes++;},
  })};
  const claim=createHeartbeatTaskClaimHandler({db,FieldValue:{increment:n=>n,serverTimestamp:now},HttpsError:Error,now});
  const request={auth:{uid:'tester'},data:{taskKey:'monthlyCardClaimed'}};
  const first=await claim(request), second=await claim(request);
  assert.equal(first.amount,30);assert.equal(second.alreadyClaimed,true);
  assert.equal(rows.get('users/tester').flowerPoints,130);assert.equal(writes,2);
});
