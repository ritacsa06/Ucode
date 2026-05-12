import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:ucode/main.dart';
import 'package:ucode/providers/auth_provider.dart';
import 'package:ucode/app/main_screen.dart';
import 'package:ucode/view/welcome/welcome_view.dart';
import 'google_fonts_test_helper.dart';

class MockAuthState extends Mock implements AuthState {}

class MockSession extends Mock implements Session {}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  configureGoogleFontsForIntegrationTests();

  late StreamController<AuthState> authStreamController;

  setUp(() {
    authStreamController = StreamController<AuthState>.broadcast();
  });

  tearDown(() {
    authStreamController.close();
  });

  testWidgets(
    'Auth Flow: Must change between Welcome and MainScreen via Stream',
    (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            authStateProvider.overrideWith(
              (ref) => authStreamController.stream,
            ),
          ],
          child: const MyApp(),
        ),
      );

      // --- User not logged in ---
      final unauthenticatedState = MockAuthState();
      when(() => unauthenticatedState.session).thenReturn(null);

      authStreamController.add(unauthenticatedState);
      await tester.pumpAndSettle();

      // Checks if we are in Welcome screen
      expect(find.byType(WelcomeView), findsOneWidget);
      expect(find.byType(MainScreen), findsNothing);

      // --- User Logged ---
      final authenticatedState = MockAuthState();
      final mockSession = MockSession();
      when(() => authenticatedState.session).thenReturn(mockSession);

      authStreamController.add(authenticatedState);
      await tester.pumpAndSettle();

      // MainScreen now
      expect(find.byType(MainScreen), findsOneWidget);
      expect(find.byType(WelcomeView), findsNothing);
    },
  );
}
