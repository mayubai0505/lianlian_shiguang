import 'package:flutter/material.dart';

String statusMasterLabel(BuildContext context) {
  switch (Localizations.localeOf(context).languageCode) {
    case 'en': return 'Enable status bar';
    case 'ja': return 'ステータス欄を表示';
    case 'ko': return '상태 표시줄 사용';
    default: return '啟用狀態欄';
  }
}

String statusMasterDescription(BuildContext context) {
  switch (Localizations.localeOf(context).languageCode) {
    case 'en': return 'Includes creator status. Story progression continues when hidden.';
    case 'ja': return 'クリエイター設定のステータス欄も含みます。非表示でも物語は進行します。';
    case 'ko': return '창작자 상태 표시줄도 포함합니다. 숨겨도 이야기는 계속 진행됩니다.';
    default: return '包含創作者自訂狀態欄；關閉仍會正常推進故事。';
  }
}

// Legacy messages have no reliable stored split. Recognize only a distinct
// trailing block of exact creator field labels. Never trim arbitrary narration.
String legacyVisibleStoryText(String text, String template) {
  final row = RegExp(r'^\s*([^：:\n]{1,50})[：:]\s*\S');
  final heading = RegExp(r'^\s*(?:【(?:狀態欄|世界狀態|狀態資訊|STATUS(?: BAR)?|WORLD STATUS)】|(?:狀態欄|世界狀態|狀態資訊|STATUS(?: BAR)?|WORLD STATUS)\s*[：:]?)\s*$', caseSensitive: false);
  final labels = <String>{};
  for (final line in template.split('\n')) {
    final label = row.firstMatch(line)?.group(1)?.trim();
    if (label != null && label.isNotEmpty &&
        !RegExp(r'^(?:規則|備註|範例|例如|請|說明|輸出規則|顯示條件|觸發條件)').hasMatch(label)) labels.add(label);
  }
  if (labels.isEmpty) return text;
  final lines = text.split('\n');
  final found = <String>{};
  var start = lines.length;
  var explicitHeading = false;
  for (var i = lines.length - 1; i >= 0; i--) {
    final line = lines[i].trim();
    if (line.isEmpty) {
      if (found.isEmpty) continue;
      break;
    }
    if (heading.hasMatch(line) && found.isNotEmpty) {
      start = i;
      explicitHeading = true;
      break;
    }
    final label = row.firstMatch(line)?.group(1)?.trim();
    if (label == null || !labels.contains(label) || found.contains(label)) break;
    // Dialogue/stage directions are not scalar legacy status rows.
    if (line.contains('「') || line.contains('」') || line.startsWith('（') || line.startsWith('(')) break;
    found.add(label);
    start = i;
  }
  if (start <= 0 || (found.length < 2 && !explicitHeading)) return text;
  if (!explicitHeading && lines[start - 1].trim().isNotEmpty) return text;
  final body = lines.take(start).join('\n').trimRight();
  // Don't strip an opening-only date/location block or an empty body.
  if (body.isEmpty || !RegExp(r'[。！？「」（）.!?]').hasMatch(body)) return text;
  return body;
}
