import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lianlian_shiguang/widgets/shiguang_guide.dart';
import 'package:lianlian_shiguang/services/guide_progress.dart';
import 'package:lianlian_shiguang/l10n/generated/app_localizations.dart';

void main() {
  test('all versioned topics have content and unique keys', () {
    expect(guideContent.keys.toSet(), GuideTopic.values.toSet());
    expect(GuideTopic.values.map((t) => GuideProgress.key(t.name)).toSet().length, GuideTopic.values.length);
    expect(guideContent.values.expand((s) => s).toSet().length, 29);
  });
  for (final locale in AppLocalizations.supportedLocales) {
    test('localized guide content $locale', () {
      final l10n = lookupAppLocalizations(locale);
      expect(l10n.shiguang_guide_title, isNotEmpty);
      expect(l10n.shiguang_guide_choose_chat, isNotEmpty);
      expect(l10n.shiguang_guide_choose_world, isNotEmpty);
      expect(l10n.shiguang_guide_choose_event, isNotEmpty);
      expect(l10n.shiguang_guide_step_count(29), isNotEmpty);
      for (final topic in GuideTopic.values) {
        expect(localizedTopicTitle(l10n, topic), isNotEmpty);
        final steps = localizedGuideSteps(l10n, topic);
        expect(steps.length, guideContent[topic]!.length);
        for (final step in steps) {
          expect(step.title, isNotEmpty); expect(step.body, isNotEmpty);
        }
      }
    });
  }
  test('manual guide uses existing main tabs', () {
    expect(GuideJourney.tabIndex(GuideTopic.home), 0);
    for (final topic in [GuideTopic.chat, GuideTopic.chatSettings, GuideTopic.agreement, GuideTopic.affection]) {
      expect(GuideJourney.tabIndex(topic), 2);
    }
    expect(GuideJourney.tabIndex(GuideTopic.moments), 3);
    for (final topic in [GuideTopic.profile, GuideTopic.character, GuideTopic.worldCreate]) {
      expect(GuideJourney.tabIndex(topic), 4);
    }
    for (final topic in [GuideTopic.world, GuideTopic.event, GuideTopic.shop]) {
      expect(GuideJourney.tabIndex(topic), 0);
    }
  });
  testWidgets('selecting a library topic delegates navigation', (tester) async {
    GuideTopic? opened;
    GuideJourney.navigate = (context, topic) async { opened = topic; return true; };
    addTearDown(() => GuideJourney.navigate = null);
    await tester.pumpWidget(const MaterialApp(locale: Locale('en'), localizationsDelegates: AppLocalizations.localizationsDelegates, supportedLocales: AppLocalizations.supportedLocales, home: GuideLibraryPage()));
    await tester.tap(find.text('Home & discovery'));
    await tester.pump();
    expect(opened, GuideTopic.home);
    expect(tester.takeException(), isNull);
  });
  test('automatic guide eligibility is conservative', () {
    for (final seen in [false, true]) {
      for (final experienced in <bool?>[false, true, null]) {
        expect(GuideProgress.allowAutomatic(seen: seen, experienced: experienced), !seen && experienced == false);
      }
    }
  });
  test('event and redemption history are independent', () {
    expect(GuideProgress.eventExperience({}, shop: false), isFalse);
    expect(GuideProgress.eventExperience({'checkInDays': 1}, shop: false), isTrue);
    expect(GuideProgress.eventExperience({'checkInDays': 1}, shop: true), isFalse);
    expect(GuideProgress.eventExperience({'taskProgress': {'a': 1}}, shop: false), isTrue);
    expect(GuideProgress.eventExperience({'claimedTasks': {'a': true}}, shop: false), isTrue);
    expect(GuideProgress.eventExperience({'redeemedShopItems': {'a': '1'}}, shop: true), isTrue);
    expect(GuideProgress.eventExperience({'redeemedShopItems': {'a': 0}}, shop: true), isFalse);
  });
  test('announcement cohort uses a fixed Taipei cutoff', () {
    expect(GuideProgress.isExistingAccount(DateTime.utc(2026, 12, 14, 15, 59)), isTrue);
    expect(GuideProgress.isExistingAccount(DateTime.utc(2026, 12, 14, 16)), isFalse);
    expect(GuideProgress.isExistingAccount(null), isFalse);
  });
  for (final size in [const Size(320, 568), const Size(390, 844), const Size(768, 1024), const Size(1440, 900), const Size(844, 390), const Size(280, 180)]) {
    test('bounded placement $size', () {
      final safe = Rect.fromLTWH(10, 10, size.width - 20, size.height - 20);
      for (final r in [null, Rect.fromLTWH(safe.left, safe.top, 40, 40), Rect.fromLTWH(safe.right - 40, safe.bottom - 40, 40, 40), Rect.fromLTWH(safe.center.dx - 20, safe.center.dy - 20, 40, 40), const Rect.fromLTWH(-100, -100, 10, 10)]) {
        final p = GuidePlacement.calculate(safe, r);
        expect(p.card.left, greaterThanOrEqualTo(safe.left));
        expect(p.card.right, lessThanOrEqualTo(safe.right + .001));
        expect(p.card.top, greaterThanOrEqualTo(safe.top));
        expect(p.card.bottom, lessThanOrEqualTo(safe.bottom + .001));
        expect(p.card.height, greaterThan(0));
        if (p.target != null) expect(p.card.overlaps(p.target!), isFalse);
      }
    });
  }
  test('mascot asset is bundled', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    final data = await rootBundle.load(GuideMascotAvatar.asset);
    expect(data.lengthInBytes, greaterThan(0));
  });
  testWidgets('guide library is scrollable and exposes all topics', (tester) async {
    await tester.pumpWidget(const MaterialApp(locale: Locale('en'), localizationsDelegates: AppLocalizations.localizationsDelegates, supportedLocales: AppLocalizations.supportedLocales, home: GuideLibraryPage()));
    expect(find.text('Shiguang guide'), findsOneWidget);
    expect(find.text('Home & discovery'), findsOneWidget);
    expect(find.byType(GuideMascotAvatar), findsOneWidget);
    expect(find.byIcon(Icons.auto_stories_outlined), findsNothing);
    expect(find.byIcon(Icons.chevron_right_rounded), findsNothing);
    expect(find.byIcon(Icons.help_outline_rounded), findsNothing);
    for (final tile in tester.widgetList<ListTile>(find.byType(ListTile))) {
      expect(tile.leading, isNull);
      expect(tile.trailing, isNull);
    }
    await tester.scrollUntilVisible(find.text('Profile & collections'), 220);
    expect(find.text('Profile & collections'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
