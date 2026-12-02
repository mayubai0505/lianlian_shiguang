'use strict';
const fs = require('node:fs');
const path = require('node:path');
const root = path.resolve(__dirname, '../..');
const file = path.join(root, 'lib/screens/chat_page.dart');
const original = fs.readFileSync(file, 'utf8');
const marker = 'CHAT_REQUEST_LIFECYCLE_V1_3';
if (original.includes(marker)) { console.log('Already applied:', file); process.exit(0); }
const crlf = original.includes('\r\n');
let s = original.replace(/\r\n/g, '\n');
function once(src, old, next) {
  if (src.split(old).length !== 2) throw Error('Missing or ambiguous anchor: '+old.slice(0,160));
  return src.replace(old, next);
}
function scoped(start, end, change) {
  const a=s.indexOf(start), b=s.indexOf(end,a+start.length);
  if(a<0||b<0||s.indexOf(start,a+start.length)>=0) throw Error('Method anchor not unique: '+start);
  s=s.slice(0,a)+change(s.slice(a,b))+s.slice(b);
}
s=once(s,'  String _currentContentLocaleKey() {\n    final locale = Localizations.localeOf(context);',`  // ${marker}: cache inherited data while the route is alive.
  // A submitted turn must not depend on State.context after an await.
  late Locale _replyLocale;
  late AppLocalizations _replyLocalizations;
  late ChatPage _replyWidget;

  String _currentContentLocaleKey() {
    final locale = _replyLocale;`);
s=once(s,'    super.initState();\n    WidgetsBinding.instance.addObserver(this);','    super.initState();\n    _replyWidget = widget;\n    WidgetsBinding.instance.addObserver(this);');
s=once(s,'    super.didChangeDependencies();\n    _chatRoute = ModalRoute.of(context);','    super.didChangeDependencies();\n    _replyLocale = Localizations.localeOf(context);\n    _replyLocalizations = AppLocalizations.of(context)!;\n    _replyWidget = widget;\n    _chatRoute = ModalRoute.of(context);');
// These helpers can execute after the originating route has been disposed.
scoped('  String get _roomLockKey {','  String _formatPoints(',t=>t.replaceAll('widget.','_replyWidget.'));
scoped('  Future<Map<String, dynamic>?> _findCommittedReply({','  bool _statusBarEnabled',t=>once(t,'widget.isTestMode','_replyWidget.isTestMode'));
scoped('  Future<void> _incrementCharacterPlayCount() async {','  Future<void> _saveUserMessageOnly(',t=>t.replaceAll('widget.','_replyWidget.'));
scoped('  Future<void> _dropEggToBackpack(dynamic egg) async {','  void _showAchievementDialog(',t=>once(t.replaceAll('widget.','_replyWidget.'),'AppLocalizations.of(context)!','_replyLocalizations'));
scoped('  String? _storySummaryRoomKey() {','  void _show',t=>t.replaceAll('widget.','_replyWidget.'));
scoped('  Future<void> _sendMessage({','  Future<String> _loadTodayPeriodContext(',t=>once(t,'    final l10n = AppLocalizations.of(context)!;','    if (!mounted) return;\n    final l10n = _replyLocalizations;'));
scoped('  Future<void> _executeMessageSending({','  String _normalizePlayerGenderForAi(',t=>{
  t=once(t,'    if (currentUser == null) {','    if (currentUser == null || currentUser.uid != _userId ||\n        _activeAiRequestId != clientRequestId) {');
  t=once(t,'    final l10n = AppLocalizations.of(context)!;',`    final l10n = _replyLocalizations;
    final requestWidget = _replyWidget;
    final requestLocale = _currentContentLocaleKey();
    final requestLanguage = _currentAiLanguageName();`);
  t=t.replaceAll('widget.','requestWidget.');
  t=once(t,'"language": _currentAiLanguageName(),','"language": requestLanguage,');
  t=once(t,'"responseLocale": _currentContentLocaleKey(),','"responseLocale": requestLocale,');
  t=once(t,'"sessionId": requestWidget.isTestMode ? _testSessionId : _sessionId,','"sessionId": requestWidget.isTestMode ? _testSessionId : requestSessionId,');
  t=once(t,'      final client = http.Client();',`      // Leaving the page is not cancellation. Only explicit stop/account change
      // or an invalid room identity may prevent this already accepted request.
      if (_activeAiRequestId != clientRequestId ||
          FirebaseAuth.instance.currentUser?.uid != userId ||
          (!requestWidget.isTestMode && (requestSessionId.isEmpty || _sessionId != requestSessionId))) return;
      final client = http.Client();`);
  t=once(t,'              await _savePaidGeminiConsentToday();\n\n              // 先釋放','              await _savePaidGeminiConsentToday();\n              if (!mounted || FirebaseAuth.instance.currentUser?.uid != userId) return;\n\n              // 先釋放');
  return t;
});
scoped('  Future<bool> _regenerateAIResponse(','  void _handleGenerationError(',t=>{
  t=once(t,'    if (currentUser == null || _statusSettingsSaving','    if (!mounted || currentUser == null || currentUser.uid != _userId || _statusSettingsSaving');
  t=once(t,'    final l10n = AppLocalizations.of(context)!;',`    final l10n = _replyLocalizations;
    final requestLocale = _currentContentLocaleKey();
    final requestLanguage = _currentAiLanguageName();`);
  t=once(t,"'language': _currentAiLanguageName(),","'language': requestLanguage,");
  t=once(t,"'responseLocale': _currentContentLocaleKey(),","'responseLocale': requestLocale,");
  t=once(t,"'sessionId': _sessionId,","'sessionId': regenSid,");
  t=once(t,'      final regenClient=http.Client();',`      if (_activeAiRequestId != clientRequestId ||
          FirebaseAuth.instance.currentUser?.uid != userId || _sessionId != regenSid) return false;
      final regenClient=http.Client();`);
  t=once(t,'if (_activeAiRequestId != clientRequestId) {\n        debugPrint(\'🛑 重新生成已停止，忽略 HTTP 結果\');','if (_activeAiRequestId != clientRequestId || FirebaseAuth.instance.currentUser?.uid != userId) {\n        debugPrint(\'🛑 重新生成已停止，忽略 HTTP 結果\');');
  return t;
});
scoped('  void _scrollToBottom() {','  Future<bool> _isBirthdayFreeChatActive()',t=>once(t,'    if (_chatScrollController.hasClients) {','    if (mounted && _chatScrollController.hasClients) {'));
// Capture the room key before awaiting, including scene-opening requests.
scoped('  Future<void> _generateCustomSceneOpening() async {','  Future<void> _handleRoleAgreementAfterReply(',t=>{
 t=once(t,'    if (_sessionId == null ||','    if (!mounted || _sessionId == null ||');
 t=once(t,'    _claimGeneration(_roomLockKey, clientRequestId);','    final requestRoomKey = _roomLockKey;\n    _claimGeneration(requestRoomKey, clientRequestId);');
 return once(t,'_releaseGeneration(_roomLockKey, clientRequestId);','_releaseGeneration(requestRoomKey, clientRequestId);');
});
// Existing project versions may include other unrelated changes. Only write
// after every exact anchor has been checked; --check never touches the source.
if (process.argv.includes('--check')) { console.log('OK: all lifecycle patch anchors matched; no files written.'); process.exit(0); }
const output=crlf?s.replace(/\n/g,'\r\n'):s;
const temp=file+'.lifecycle-v13.tmp';
try { fs.writeFileSync(temp,output,'utf8'); fs.renameSync(temp,file); }
finally { if(fs.existsSync(temp))fs.unlinkSync(temp); }
console.log('Applied:',file);
