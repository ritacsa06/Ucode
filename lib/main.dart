import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:ucode/app/main_screen.dart';
import 'package:ucode/view/register/register_view.dart';
import 'package:ucode/view/select_language/language_selection_screen.dart';
import 'package:ucode/view/login/login_view.dart';
import 'package:ucode/view/register/register_view.dart';
import 'package:ucode/view/welcome/welcome_view.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  await Supabase.initialize(
    url: dotenv.env['SUPABASE_URL']!,
    anonKey: dotenv.env['SUPABASE_ANON_KEY']!,
  );
  await Supabase.instance.client.auth
      .signOut(); // this will be deleted in the future
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ucode',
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
      routes: {
        '/login': (_) => LoginScreen(onLoginSuccess: () => const MainScreen()),
        '/register': (_) => const RegisterPageView(),
        '/language':(_) => LanguageSelectionScreen(),
        '/home': (_) => const MainScreen(),
        '/signIn': (_) => const WelcomeView(),
      },
      home: WelcomeView(),
    );
  }
}
