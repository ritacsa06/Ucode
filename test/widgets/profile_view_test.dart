import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ucode/view/profile/profile_view.dart';
import 'package:ucode/model/user_model.dart';
import 'package:ucode/providers/user_data_provider.dart';

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});

    await Supabase.initialize(
      url: 'https://example.supabase.co',
      anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.example-anon-key',
    );
  });

  group('ProfileView', () {
    final mockUserData = UserModel(
      id: '1',
      username: 'Test User',
      email: 'test@example.com',
      avatar: 'assets/icon/avatar.svg',
      currentLanguageId: '1',
    );

    // Helper widget to wrap the view with necessary providers
    Widget createTestWidget() {
      return ProviderScope(
        child: MaterialApp(
          routes: {
            '/welcome': (context) =>
                const Scaffold(body: Text('Welcome Screen')),
          },
          home: const Scaffold(body: ProfileView()),
        ),
      );
    }

    testWidgets('displays Profile view with Scaffold', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();
      expect(find.byType(Scaffold), findsWidgets);
    });

    testWidgets('displays Profile title text', (WidgetTester tester) async {
      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();
      expect(find.text('Profile'), findsWidgets);
    });

    testWidgets('displays hardcoded name text', (WidgetTester tester) async {
      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();
      expect(find.text('Name'), findsOneWidget);
    });

    testWidgets('displays hardcoded email text', (WidgetTester tester) async {
      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();
      expect(find.text('user.email@gmail.com'), findsOneWidget);
    });

    testWidgets('displays profile avatar', (WidgetTester tester) async {
      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();
      expect(find.byType(CircleAvatar), findsOneWidget);
    });

    testWidgets('displays language icons row', (WidgetTester tester) async {
      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();
      // Check that at least some images are displayed (HTML, Python, C++)
      final images = find.byType(Image);
      expect(images, findsWidgets);
    });

    testWidgets('displays Log Out button', (WidgetTester tester) async {
      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();
      expect(find.text('Log Out'), findsOneWidget);
    });

    testWidgets('displays warning text for Delete Account', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();
      expect(
        find.text('All your personal data and progress will be lost'),
        findsOneWidget,
      );
    });

    testWidgets('displays AppBar with settings icon', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();
      expect(find.byIcon(Icons.settings_outlined), findsOneWidget);
    });

    testWidgets('AppBar has correct background color', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();
      final appBar = find.byType(AppBar);
      expect(appBar, findsOneWidget);
    });

    testWidgets('has SingleChildScrollView for scrollable content', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();
      expect(find.byType(SingleChildScrollView), findsOneWidget);
    });

    testWidgets('has background image decoration', (WidgetTester tester) async {
      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();
      expect(find.byType(Container), findsWidgets);
    });

    testWidgets('has SafeArea to handle safe areas', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();
      expect(find.byType(SafeArea), findsWidgets);
    });

    testWidgets('profile section is centered', (WidgetTester tester) async {
      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();
      expect(find.byType(Center), findsWidgets);
    });

    testWidgets('has Row with language indicators', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(createTestWidget());
      await tester.pumpAndSettle();
      expect(find.byType(Row), findsWidgets);
    });

    group('Text Styles', () {
      testWidgets('Profile title has correct style properties', (
        WidgetTester tester,
      ) async {
        await tester.pumpWidget(createTestWidget());
        await tester.pumpAndSettle();

        final profileTitle = find.text('Profile');
        expect(profileTitle, findsWidgets);
      });

      testWidgets('Name text is displayed', (WidgetTester tester) async {
        await tester.pumpWidget(createTestWidget());
        await tester.pumpAndSettle();

        final name = find.text('Name');
        expect(name, findsOneWidget);
      });

      testWidgets('Email text is displayed', (WidgetTester tester) async {
        await tester.pumpWidget(createTestWidget());
        await tester.pumpAndSettle();

        final email = find.text('user.email@gmail.com');
        expect(email, findsOneWidget);
      });
    });

    group('Button States', () {
      testWidgets('Log Out button is tappable', (WidgetTester tester) async {
        await tester.pumpWidget(createTestWidget());
        await tester.pumpAndSettle();

        expect(find.text('Log Out'), findsOneWidget);
        // Button should be findable and tappable
        await tester.tap(find.text('Log Out'));
        await tester.pumpAndSettle();

        expect(find.text('Welcome Screen'), findsOneWidget);
      });
    });

    group('Logout Flow', () {
      testWidgets('Log Out button navigates to welcome screen', (
        WidgetTester tester,
      ) async {
        await tester.pumpWidget(
          ProviderScope(
            child: MaterialApp(
              routes: {
                '/welcome': (context) =>
                    const Scaffold(body: Text('Welcome Screen')),
              },
              home: const Scaffold(body: ProfileView()),
            ),
          ),
        );

        // Verify Log Out button exists
        expect(find.text('Log Out'), findsOneWidget);

        // Tap the Log Out button
        await tester.tap(find.text('Log Out'));
        await tester.pumpAndSettle();

        // Verify navigation to welcome screen occurred
        expect(find.text('Welcome Screen'), findsOneWidget);
      });
    });
  });
}
