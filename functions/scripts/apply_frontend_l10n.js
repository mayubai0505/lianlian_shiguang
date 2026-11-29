// Only replaces UI text in the existing frontend files. Never deploys or edits billing logic.
const fs = require('fs');
const path = require('path');
const root = process.cwd();
const importLine = "import 'package:lianlian_shiguang/l10n/generated/app_localizations.dart';";
const edits = {
  'lib/screens/profile_page.dart': [
    ["const Text('任務資料讀取失敗，請返回後重試')", 'Text(l10n.heartbeat_tasks_load_failed)'],
    ["'拾光月契：每日專屬贈禮'", "'${l10n.shop_monthly_v2_name} · ${l10n.monthly_v2_daily_title}'"],
    ["'每日領取30朵花花'", 'l10n.monthly_v2_daily_desc'],
    ['              : l10n.task_monthly_subtitle_inactive,', '              : (monthlyV2Active(preview: _monthlyPreview) ? l10n.monthly_v2_task_locked : l10n.task_monthly_subtitle_inactive),'],
  ],
  'lib/services/purchase_service.dart': [
    ["_buildPerkRow('🌸', '心動日記每日領取30朵花花')", "_buildPerkRow('🌸', l10n.monthly_v2_daily_desc)"],
    ["_buildPerkRow('🎁', '有效期間儲值額外加贈5%')", "_buildPerkRow('🎁', l10n.monthly_v2_topup_desc)"],
    ["_buildPerkRow('🦋', '月契限定收藏請至信箱領取')", "_buildPerkRow('🦋', l10n.monthly_v2_collection_claim)"],
    ["'首購 +$firstPurchasePercent%'", 'l10n.shop_first_bonus_percent(firstPurchasePercent)'],
    ["'月契會員 +$memberBonusPercent%'", 'l10n.shop_member_bonus_percent(memberBonusPercent)'],
    ["builder: (context) => AlertDialog(\n        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),", "builder: (context) => AlertDialog(\n        scrollable: true,\n        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),"],
  ],
  'lib/widgets/monthly_member_badge.dart': [
    ["message: '月契會員徽章'", 'message: AppLocalizations.of(context)!.monthly_v2_badge_title'],
  ],
  'lib/screens/comment_bottom_sheet.dart': [
    ['IconButton(icon: const Icon(Icons.refresh), onPressed: () => _retryPhoto(c))', 'IconButton(icon: const Icon(Icons.refresh), tooltip: AppLocalizations.of(context)!.comment_photo_reload, onPressed: () => _retryPhoto(c))'],
  ],
  'lib/screens/notification_list_page.dart': [
    ["return widget.rewardType == 'avatar_frame' ? '限定頭像框' : '限定貼圖';", "final l10n = AppLocalizations.of(context)!;\n    return widget.rewardType == 'avatar_frame' ? l10n.avatar_frame_message : l10n.memory_collection_stickers1;"],
    ["? '已領取頭像框：${claimedName.isNotEmpty ? claimedName : _rewardName}'", '? l10n.reward_claim_named(claimedName.isNotEmpty ? claimedName : _rewardName)'],
    ["? '已領取貼圖：${claimedName.isNotEmpty ? claimedName : _rewardName}'", '? l10n.reward_claim_named(claimedName.isNotEmpty ? claimedName : _rewardName)'],
  ],
};
const apply = process.argv.includes('--apply');
const plans = [];
const errors = [];
for (const [relative, pairs] of Object.entries(edits)) {
  const target = path.join(root, relative);
  if (!fs.existsSync(target)) { errors.push(`${relative}: missing`); continue; }
  const original = fs.readFileSync(target, 'utf8');
  const crlf = original.includes('\r\n');
  let result = original.replace(/\r\n/g, '\n');
  for (const [oldText, newText] of pairs) {
    const count = result.split(oldText).length - 1;
    if (count === 0 && result.includes(newText)) continue; // already applied
    if (count !== 1) { errors.push(`${relative}: expected 1 match, got ${count}: ${oldText.slice(0, 85)}`); continue; }
    result = result.replace(oldText, () => newText);
  }
  if (relative.endsWith('monthly_member_badge.dart') && !result.includes(importLine)) {
    result = importLine + '\n' + result;
  }
  if (crlf) result = result.replace(/\n/g, '\r\n');
  plans.push({relative, target, original, result});
}
if (errors.length) {
  console.error('No files were changed. The local files differ from the expected version:');
  errors.forEach(e => console.error(' - ' + e));
  process.exit(1);
}
const stamp = new Date().toISOString().replace(/[^0-9]/g, '');
for (const plan of plans) {
  if (plan.original === plan.result) { console.log('Already applied: ' + plan.relative); continue; }
  console.log((apply ? 'Patched: ' : 'Ready: ') + plan.relative);
  if (apply) {
    const backup = path.join(root, '.l10n_backup', stamp, plan.relative);
    fs.mkdirSync(path.dirname(backup), {recursive: true});
    fs.writeFileSync(backup, plan.original, 'utf8');
    fs.writeFileSync(plan.target, plan.result, 'utf8');
  }
}
if (apply) console.log('Done. Run flutter gen-l10n, then flutter analyze. Backups (if changed): .l10n_backup/' + stamp);
else console.log('Dry-run only. Run again with --apply to write changes.');
