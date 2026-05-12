import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:ucode/app/app_root.dart';

import 'test_main.dart' as app;

const String kTestPassword = 'Test1234!';

String uniqueTestEmail([String prefix = 'integration']) {
  return '${prefix}_${DateTime.now().millisecondsSinceEpoch}@ucode.test';
}

Future<void> launchFreshApp(WidgetTester tester) async {
  await app.main();
  await tester.pumpAndSettle(const Duration(seconds: 5));

  await Supabase.instance.client.auth.signOut();
  resetAppProviders();
  await tester.pumpAndSettle(const Duration(seconds: 2));
}

Future<void> startLoginFlow(
  WidgetTester tester, {
  required String email,
  required String password,
}) async {
  await tester.tap(find.text('Sign In'));
  await tester.pumpAndSettle();

  await tester.enterText(find.byKey(const Key('loginEmailField')), email);
  await tester.pumpAndSettle();

  await tester.enterText(find.byKey(const Key('loginPasswordField')), password);
  await tester.pumpAndSettle();

  await tester.tap(find.text('Login'));
  await tester.pumpAndSettle(const Duration(seconds: 5));
}

Future<void> startRegisterFlow(
  WidgetTester tester, {
  required String name,
  required String email,
  required String password,
}) async {
  await tester.tap(find.text('Register here'));
  await tester.pumpAndSettle();

  await tester.enterText(find.byKey(const Key('nameField')), name);
  await tester.pumpAndSettle();

  await tester.enterText(find.byKey(const Key('emailField')), email);
  await tester.pumpAndSettle();

  await tester.enterText(find.byKey(const Key('passwordField')), password);
  await tester.pumpAndSettle();

  await tester.tap(find.byKey(const Key('subitButton')));
  await tester.pumpAndSettle(const Duration(seconds: 5));
}

Future<void> completeOnboardingToHome(
  WidgetTester tester, {
  String languageName = 'Python',
  int avatarIndex = 0,
}) async {
  await tester.tap(find.text(languageName));
  await tester.pumpAndSettle();

  await tester.tap(find.text('Start Learning'));
  await tester.pumpAndSettle(const Duration(seconds: 3));

  await tester.tap(find.byType(GestureDetector).at(avatarIndex));
  await tester.pumpAndSettle();

  await tester.tap(find.text('Start Learning'));
  await tester.pumpAndSettle(const Duration(seconds: 3));
}
