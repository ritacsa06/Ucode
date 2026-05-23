import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ucode/app/main_screen.dart';
import 'package:ucode/model/badges_model.dart';
import 'package:ucode/model/language_model.dart';
import 'package:ucode/model/level_model.dart';
import 'package:ucode/providers/auth_provider.dart';
import 'package:ucode/view/congratulations/congratulations_view.dart';
import 'package:ucode/view/exercises/exercises_view.dart';
import 'package:ucode/view/login/login_view.dart';
import 'package:ucode/view/register/register_view.dart';
import 'package:ucode/view/select_avatar/select_avatar_view.dart';
import 'package:ucode/view/select_language/language_selection_screen.dart';
import 'package:ucode/view/settings/settings_view.dart';
import 'package:ucode/view/theory/theory_view.dart';
import 'package:ucode/view/welcome/welcome_view.dart';

final Map<String, WidgetBuilder> simpleRoutes = {
  '/login': (context) => LoginScreen(onLoginSuccess: () => const MainScreen()),
  '/register': (context) => const RegisterPageView(),
  '/home': (context) => const MainScreen(),
  '/welcome': (context) => const WelcomeView(),
  '/settings': (context) => const SettingsView(),
};

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authStateProvider);

    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      onGenerateRoute: (settings) {
        if (simpleRoutes.containsKey(settings.name)) {
          return MaterialPageRoute(builder: simpleRoutes[settings.name]!);
        }

        if (settings.name == '/exercises') {
          final args =
              settings.arguments as ({LevelModel level, String language});

          return MaterialPageRoute(
            builder: (context) =>
                ExercisesView(level: args.level, language: args.language),
          );
        }

        if (settings.name == '/theory') {
          final args =
              settings.arguments as ({LevelModel level, String language});

          return MaterialPageRoute(
            builder: (context) =>
                TheoryView(level: args.level, language: args.language),
          );
        }

        if (settings.name == '/select_language') {
          final arguments = settings.arguments;
          final LanguageModel? language =
              arguments is ({LanguageModel language})
              ? arguments.language
              : null;

          return MaterialPageRoute(
            builder: (context) => LanguageSelectionScreen(language: language),
          );
        }

        if (settings.name == '/select_avatar') {
          final arguments = settings.arguments;
          final String? avatarPath = arguments is ({String avatarPath})
              ? arguments.avatarPath
              : null;

          return MaterialPageRoute(
            builder: (context) =>
                AvatarSelectionView(selectedAvatar: avatarPath),
          );
        }

        if (settings.name == '/congratulations') {
          final args =
              settings.arguments
                  as ({
                    LevelModel level,
                    String language,
                    BadgesModel? unlockedBadge,
                  });

          return MaterialPageRoute(
            builder: (context) => CongratulationsView(
              language: args.language,
              level: args.level,
              unlockedBadge: args.unlockedBadge,
            ),
          );
        }
        return null;
      },
      home: authState.when(
        data: (state) {
          if (state.session != null) {
            return const MainScreen();
          }
          return const WelcomeView();
        },
        loading: () => const Scaffold(
          body: Center(
            child: CircularProgressIndicator(color: Color(0xFF1A3A6B)),
          ),
        ),
        error: (err, stack) => const WelcomeView(),
      ),
    );
  }
}
