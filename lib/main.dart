import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:ucode/app/main_screen.dart';
import 'package:ucode/model/level_model.dart';
import 'package:ucode/view/exercises/exercises_view.dart';
import 'package:ucode/view/register/register_view.dart';
import 'package:ucode/view/select_language/language_selection_screen.dart';
import 'package:ucode/view/login/login_view.dart';
import 'package:ucode/view/welcome/welcome_view.dart';
import 'package:ucode/providers/auth_provider.dart';

final Map<String, WidgetBuilder> simpleRoutes = {
  '/login': (context) => LoginScreen(onLoginSuccess: () => const MainScreen()),
  '/register': (context) => const RegisterPageView(),
  '/home': (context) => const MainScreen(),
  '/signIn': (context) => const WelcomeView(),
  '/select_language': (context) => const LanguageSelectionScreen(),
};

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load(fileName: ".env");

  await Supabase.initialize(
    url: dotenv.env['SUPABASE_URL']!,
    anonKey: dotenv.env['SUPABASE_ANON_KEY']!,
  );

  runApp(const ProviderScope(child: MyApp()));

  await Supabase.instance.client.auth
      .signOut(); // this will be deleted in the future
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authStateProvider);

    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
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
        return null;
      },
      home: authState.when(
        data: (state) {
          // Se houver sessão ativa no Supabase (cache), vai para a MainScreen
          if (state.session != null) {
            return const MainScreen();
          }
          // Caso contrário, mostra o Welcome/Login
          return const WelcomeView();
        },
        // Mostrado durante o pequeno delay de leitura do disco
        loading: () => const Scaffold(
          body: Center(
            child: CircularProgressIndicator(color: Color(0xFF1A3A6B)),
          ),
        ),
        // Caso ocorra um erro inesperado na inicialização
        error: (err, stack) => const WelcomeView(),
      ),
    );
  }
}
