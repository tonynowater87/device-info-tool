import 'dart:convert';

import 'package:device_info_tool/l10n/app_localizations.dart';
import 'package:device_info_tool/view/intentbuttons/intent_buttons_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Locales that have a translation table in AppLocalizations
const _translatedLocales = [
  Locale('en'),
  Locale('zh', 'TW'),
  Locale('zh', 'CN'),
  Locale('ja'),
  Locale('ko'),
  Locale('es'),
  Locale('fr'),
  Locale('de'),
  Locale('ar'),
  Locale('pt'),
];

Future<IntentButtonsPageState> _pumpPage(WidgetTester tester, Locale locale) async {
  await tester.pumpWidget(MaterialApp(
    locale: locale,
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    supportedLocales: AppLocalizations.supportedLocales,
    home: const Scaffold(body: IntentButtonsPage()),
  ));
  await tester.pumpAndSettle();
  return tester.state<IntentButtonsPageState>(find.byType(IntentButtonsPage));
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  for (final locale in _translatedLocales) {
    testWidgets('every intent action has a label in $locale', (tester) async {
      final state = await _pumpPage(tester, locale);
      final actions = state.defaultActions(state.context);

      expect(actions.length, 63);
      expect(actions.map((a) => a.id).toSet().length, actions.length,
          reason: 'ids must be unique');
      expect(actions.map((a) => a.action).toSet().length, actions.length,
          reason: 'actions must be unique');
      for (final action in actions) {
        expect(action.buttonText.trim(), isNotEmpty, reason: action.id);
      }
      expect(AppLocalizations.of(state.context).intentNotSupported.trim(), isNotEmpty);
    });
  }

  testWidgets('includes the system navigation (navigation mode) page', (tester) async {
    final state = await _pumpPage(tester, const Locale('zh', 'TW'));
    final navigation = state
        .defaultActions(state.context)
        .singleWhere((a) => a.id == 'navigation_mode');

    expect(navigation.action, 'com.android.settings.NAVIGATION_MODE_SETTINGS');
    expect(navigation.buttonText, '系統操作模式');
  });

  testWidgets('a saved order keeps its order and gets new actions appended', (tester) async {
    // Simulate a user who reordered the original list before the new actions existed
    const savedIds = ['wifi', 'settings', 'bluetooth'];
    SharedPreferences.setMockInitialValues({
      'intent_actions_order': jsonEncode([
        for (final id in savedIds) {'id': id, 'buttonText': id, 'action': id},
      ]),
    });

    final state = await _pumpPage(tester, const Locale('en'));
    final ids = state.actions.map((a) => a.id).toList();

    expect(ids.take(savedIds.length), savedIds);
    expect(ids.length, 63);
    expect(ids, contains('navigation_mode'));
  });
}
