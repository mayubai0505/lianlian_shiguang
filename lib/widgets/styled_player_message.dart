import 'package:flutter/material.dart';

// Presentation only: never modify the player text saved or sent to the model.
// Explicit dialogue uses quotes; otherwise unmarked player input is dialogue.
final RegExp _playerMessageTokens = RegExp(
  r'/\*.*?\*/|（.*?）|\(.*?\)|「.*?」|『.*?』|“.*?”|".*?"',
  dotAll: true,
);

bool _isPlayerAction(String token) => token.startsWith('（') ||
    token.startsWith('(') || token.startsWith('/*');

Widget buildStyledPlayerMessage(
  String message,
  ThemeData theme,
  TextStyle baseStyle, {
  bool? darkOverride,
}) {
  final dark = darkOverride ?? (theme.brightness == Brightness.dark);

  final dialogueStyle = baseStyle.copyWith(
    color: dark ? Colors.white : Colors.black,
  );

  final actionStyle = baseStyle.copyWith(
    color: dark
        ? const Color(0xFFAD92CF)
        : theme.colorScheme.primary,
  );
  if (message.isEmpty) return Text(message, style: dialogueStyle);

  final matches = _playerMessageTokens.allMatches(message).toList();
  if (matches.isEmpty) return Text(message, style: dialogueStyle);
  final hasQuotedDialogue = matches.any((m) => !_isPlayerAction(m.group(0)!));
  final outsideStyle = hasQuotedDialogue ? actionStyle : dialogueStyle;
  final spans = <TextSpan>[];
  var cursor = 0;
  for (final match in matches) {
    if (match.start > cursor) {
      spans.add(TextSpan(text: message.substring(cursor, match.start), style: outsideStyle));
    }
    final token = match.group(0)!;
    spans.add(TextSpan(text: token, style: _isPlayerAction(token) ? actionStyle : dialogueStyle));
    cursor = match.end;
  }
  if (cursor < message.length) {
    spans.add(TextSpan(text: message.substring(cursor), style: outsideStyle));
  }
  // Preserve all punctuation, spaces and line breaks as originally typed.
  return Text.rich(TextSpan(children: spans));
}

// White text needs a dark surface even for themes with a light primaryContainer.
Color playerMessageBubbleColor(ThemeData theme, {bool? darkOverride}) {
  final dark = darkOverride ?? (theme.brightness == Brightness.dark);
  final surface = darkOverride == null
      ? theme.colorScheme.surface
      : dark ? const Color(0xFF171419) : Colors.white;
  return Color.alphaBlend(theme.colorScheme.primary.withValues(alpha: 0.18), surface);
}
