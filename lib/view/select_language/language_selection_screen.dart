import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ucode/view/select_language/widgets/language_button.dart';
import 'package:ucode/widgets/app_bar.dart';
import 'package:ucode/widgets/custom_button.dart';
import 'package:ucode/providers/language_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LanguageSelectionScreen extends ConsumerStatefulWidget {
  const LanguageSelectionScreen({super.key});

  @override
  ConsumerState<LanguageSelectionScreen> createState() =>
      _LanguageSelectionScreenState();
}

class _LanguageSelectionScreenState
    extends ConsumerState<LanguageSelectionScreen> {
  final List<Map<String, dynamic>> _languages = [
    // 👈 aqui
    {'name': 'Python', 'icon': 'assets/icon/python.png'},
    {'name': 'C++', 'icon': 'assets/icon/cpp.png'},
    {'name': 'HTML', 'icon': 'assets/icon/HTML.png'},
  ];

  Future<void> _onStartLearning() async {
    final selectedLanguage = ref.read(languageProvider);
    if (selectedLanguage == null) return;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('language_selected', true);
    await prefs.setString('selected_language', selectedLanguage);

    if (!mounted) return;
    Navigator.pushReplacementNamed(context, '/home');
  }

  @override
  Widget build(BuildContext context) {
    final selectedLanguage = ref.watch(languageProvider);
    return Scaffold(
      appBar: CustomAppBar(),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1A3A6B), Color(0xFF0D7A6B)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Column(
              children: [
                const SizedBox(height: 32),

                Text(
                  'Please select a language\nto start your journey!',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 60),

                ..._languages.map(
                  (lang) => LanguageButton(
                    name: lang['name'] as String,
                    iconPath: lang['icon'] as String,
                    isSelected: selectedLanguage == lang['name'],
                    onTap: () {
                      ref
                          .read(languageProvider.notifier)
                          .selectLanguage(lang['name']);
                    },
                  ),
                ),

                const Spacer(),

                CustomButton(
                  text: 'Start Learning',
                  width: 327,
                  height: 45,
                  buttonColor: const Color(0xFFFFD647),
                  textColor: const Color(0xFF00346F),
                  onPressed: selectedLanguage == null ? null : _onStartLearning,
                ),

                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
