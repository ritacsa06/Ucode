// integration_test/auth_flow_test.dart
//
// Tests auth-related flows:
// - Welcome -> Login -> (valid credentials) -> lands on Home
// - Welcome -> Register -> (fills form) -> proceeds to language selection
// - Invalid login (wrong password) -> shows error

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:gotrue/gotrue.dart';
import 'package:ucode/app/main_app.dart';
import 'package:ucode/app/main_screen.dart';
import 'package:ucode/view/welcome/welcome_view.dart';
import 'package:ucode/view/login/login_view.dart';
import 'package:ucode/view/register/register_view.dart';
import 'package:ucode/view/select_language/language_selection_screen.dart';
import 'package:ucode/providers/login_provider.dart';
import 'package:ucode/providers/register_provider.dart';
import 'package:ucode/providers/auth_provider.dart';
import 'google_fonts_test_helper.dart';

class FakeLoginNotifier extends LoginNotifier {
  Future<void> Function(String email, String password)? onLogin;

  @override
  Future<void> login(String email, String password) {
    if (onLogin != null) return onLogin!(email, password);
    return super.login(email, password);
  }
}

class FakeRegisterNotifier extends RegisterNotifier {
  Future<void> Function(String name, String email, String password)? onRegister;

  @override
  Future<void> register(String name, String email, String password) {
    if (onRegister != null) return onRegister!(name, email, password);
    return super.register(name, email, password);
  }
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  configureGoogleFontsForIntegrationTests();

  testWidgets('Welcome -> Login (valid) -> lands on Home', (tester) async {
    final authStreamController = StreamController<AuthState>.broadcast();

    final fakeLogin = FakeLoginNotifier();
    fakeLogin.onLogin = (email, password) async {
      fakeLogin.state = const AsyncLoading();
      await Future.delayed(const Duration(milliseconds: 100));
      fakeLogin.state = const AsyncData(null);
    };

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authStateProvider.overrideWith((ref) => authStreamController.stream),
          loginProvider.overrideWith(() => fakeLogin),
        ],
        child: const MyApp(),
      ),
    );

    // Unauthenticated - AuthState requires (event, session)
    authStreamController.add(
      const AuthState(AuthChangeEvent.initialSession, null),
    );
    await tester.pumpAndSettle();

    expect(find.byType(WelcomeView), findsOneWidget);

    // Navigate to Login
    await tester.tap(find.text('Sign In'));
    await tester.pumpAndSettle();

    expect(find.byType(LoginScreen), findsOneWidget);

    final fields = find.byType(TextField);
    await tester.enterText(fields.at(0), 'test@ucode.test');
    await tester.enterText(fields.at(1), 'Test1234!');
    await tester.pumpAndSettle();

    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle(const Duration(seconds: 1));

    // After successful fake login, app should navigate to Home
    expect(find.byType(MainScreen), findsOneWidget);

    authStreamController.close();
  });

  testWidgets(
    'Welcome -> Register -> proceeds to Language Selection (on submit)',
    (tester) async {
      final authStreamController = StreamController<AuthState>.broadcast();

      final fakeRegister = FakeRegisterNotifier();
      fakeRegister.onRegister = (name, email, password) async {
        fakeRegister.state = const AsyncLoading();
        await Future.delayed(const Duration(milliseconds: 100));
        fakeRegister.state = const AsyncData(null);
      };

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            authStateProvider.overrideWith(
              (ref) => authStreamController.stream,
            ),
            registerProvider.overrideWith(() => fakeRegister),
          ],
          child: const MyApp(),
        ),
      );

      authStreamController.add(
        const AuthState(AuthChangeEvent.initialSession, null),
      );
      await tester.pumpAndSettle();

      // Navigate to register
      await tester.tap(find.text('Register here'));
      await tester.pumpAndSettle();

      expect(find.byType(RegisterPageView), findsOneWidget);

      await tester.enterText(
        find.byKey(const Key('nameField')),
        'Integration Tester',
      );
      await tester.enterText(
        find.byKey(const Key('emailField')),
        'integration_test@ucode.test',
      );
      await tester.enterText(
        find.byKey(const Key('passwordField')),
        'Test1234!',
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('subitButton')));
      await tester.pumpAndSettle();

      expect(find.byType(LanguageSelectionScreen), findsOneWidget);

      authStreamController.close();
    },
  );

  testWidgets(
    'Invalid login (wrong password) -> shows error message on screen',
    (tester) async {
      final authStreamController = StreamController<AuthState>.broadcast();

      final fakeLogin = FakeLoginNotifier();
      fakeLogin.onLogin = (email, password) async {
        fakeLogin.state = const AsyncLoading();
        await Future.delayed(const Duration(milliseconds: 50));
        fakeLogin.state = AsyncError(
          'Invalid login credentials. Please try again.',
          StackTrace.current,
        );
      };

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            authStateProvider.overrideWith(
              (ref) => authStreamController.stream,
            ),
            loginProvider.overrideWith(() => fakeLogin),
          ],
          child: const MyApp(),
        ),
      );

      authStreamController.add(
        const AuthState(AuthChangeEvent.initialSession, null),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Sign In'));
      await tester.pumpAndSettle();

      final fields = find.byType(TextField);
      await tester.enterText(fields.at(0), 'test@ucode.test');
      await tester.enterText(fields.at(1), 'WrongPassword');
      await tester.pumpAndSettle();

      await tester.tap(find.text('Login'));
      await tester.pumpAndSettle(const Duration(seconds: 1));

      expect(find.textContaining('Invalid login credentials'), findsOneWidget);

      authStreamController.close();
    },
  );
}
