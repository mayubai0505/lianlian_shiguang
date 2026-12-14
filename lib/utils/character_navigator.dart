import 'package:flutter/material.dart';
import 'package:lianlian_shiguang/l10n/generated/app_localizations.dart';

import '../repositories/character_repository.dart';
import '../screens/character_profile_page.dart';
import '../screens/private_character_profile_page.dart';

class CharacterNavigator {
  CharacterNavigator._();

  static Future<void> open(
      BuildContext context, {
        required String characterId,
        String? fallbackName,
        String? sessionId,
        bool rootNavigator = false,
      }) async {
    final String trimmedId =
    characterId.trim();

    // 先檢查 ID，再查快取
    if (trimmedId.isEmpty) {
      _showUnavailableDialog(
        context,
        fallbackName: fallbackName,
      );
      return;
    }

    final bool hasCachedCharacter =
    CharacterRepository.hasValidCache(
      trimmedId,
    );

    final navigator = Navigator.of(context, rootNavigator: rootNavigator);
    final dialogNavigator = Navigator.of(context, rootNavigator: true);
    DialogRoute<void>? loadingRoute;
    void closeLoading() {
      final route = loadingRoute;
      loadingRoute = null;
      if (route != null && route.isActive && dialogNavigator.mounted) {
        dialogNavigator.removeRoute(route);
      }
    }

    // Remove this exact dialog, never pop a different route in a nested navigator.
    if (!hasCachedCharacter) {
      final route = DialogRoute<void>(context: context,
        barrierDismissible: false,
        builder: (_) => const PopScope(canPop: false,
          child: Center(child: CircularProgressIndicator())),
      );
      loadingRoute = route;
      dialogNavigator.push(route);
    }

    try {
      final result = await CharacterRepository.findById(trimmedId);
      closeLoading();
      if (!context.mounted || !navigator.mounted) return;

      switch (result.status) {
        case CharacterLookupStatus
            .publicCharacter:
          final character =
              result.character;

          if (character == null) {
            _showUnavailableDialog(
              context,
              fallbackName: fallbackName,
            );
            return;
          }

          await navigator.push(
            MaterialPageRoute(
              builder: (_) =>
                  CharacterProfilePage(
                    character: character,
                    characterId: trimmedId,
                    sessionId: sessionId,
                  ),
            ),
          );
          break;

        case CharacterLookupStatus
            .ownPrivateCharacter:
          final character =
              result.character;

          if (character == null) {
            _showUnavailableDialog(
              context,
              fallbackName: fallbackName,
            );
            return;
          }

          await navigator.push(
            MaterialPageRoute(
              builder: (_) =>
                  PrivateCharacterProfilePage(
                    character: character,
                  ),
            ),
          );
          break;

        case CharacterLookupStatus.unavailable:
          _showUnavailableDialog(
            context,
            fallbackName: fallbackName,
          );
          break;
      }
    } catch (e, stackTrace) {
      debugPrint(
        '❌ CharacterNavigator 開啟失敗：$e',
      );
      debugPrintStack(
        stackTrace: stackTrace,
      );
      closeLoading();

      if (!context.mounted) {
        return;
      }

      _showErrorDialog(context);
    } finally {
      closeLoading();
    }
  }

  static void _showUnavailableDialog(
      BuildContext context, {
        String? fallbackName,
      }) {
    final l10n = AppLocalizations.of(context)!;
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius:
            BorderRadius.circular(20),
          ),
          title: Text(
            l10n.character_navigator_confidential_title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (fallbackName != null &&
                  fallbackName.trim().isNotEmpty)
                Text(
                  fallbackName.trim(),
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey,
                  ),
                ),

              const SizedBox(height: 10),

              Text(
                l10n.character_navigator_unavailable_message,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.grey,
                  height: 1.5,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: Text(l10n.character_navigator_got_it),
            ),
          ],
        );
      },
    );
  }

  static void _showErrorDialog(
      BuildContext context,
      ) {
    final l10n = AppLocalizations.of(context)!;
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius:
            BorderRadius.circular(20),
          ),
          title: Text(l10n.character_navigator_load_failed_title),
          content: Text(
            l10n.character_navigator_load_failed_message,
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: Text(l10n.character_navigator_confirm),
            ),
          ],
        );
      },
    );
  }
}