import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:ucode/app/main_screen.dart';
import 'package:ucode/model/language_model.dart';
import 'package:ucode/model/level_model.dart';
import 'package:ucode/view/exercises/exercises_view.dart';
import 'package:ucode/view/register/register_view.dart';
import 'package:ucode/view/select_avatar/select_avatar_view.dart';
import 'package:ucode/view/select_language/language_selection_screen.dart';
import 'package:ucode/view/login/login_view.dart';
import 'package:ucode/view/welcome/welcome_view.dart';
import 'package:ucode/view/theory/theory_view.dart';
import 'package:ucode/providers/auth_provider.dart';

final Map<String, WidgetBuilder> simpleRoutes = {
  '/login': (context) => LoginScreen(onLoginSuccess: () => const MainScreen()),
  '/register': (context) => const RegisterPageView(),
  '/home': (context) => const MainScreen(),
  '/welcome': (context) => const WelcomeView(),
};

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load(fileName: ".env");

  await Supabase.initialize(
    url: dotenv.env['SUPABASE_URL']!,
    anonKey: dotenv.env['SUPABASE_ANON_KEY']!,
  );

  runApp(const ProviderScope(child: MyApp()));
}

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
