import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ucode/providers/language_selection_provider.dart';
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
  int? _selectedIndex;

  final List<Map<String, dynamic>> _languages = [
    {
      'id': 'c56f96a0-1085-46ad-ac21-88754b0d0bf6',
      'name': 'Python',
      'icon': 'assets/icon/python.png',
    },
    {
      'id': '9e9b8249-9dab-4cf7-87b4-7b77e9c75faf',
      'name': 'C++',
      'icon': 'assets/icon/cpp.png',
    },
    {
      'id': '3ec15f9d-f4ff-4a41-8bc2-6ac72d751577',
      'name': 'HTML',
      'icon': 'assets/icon/HTML.png',
    },
  ];

  Future<void> _onStartLearning() async {
    if (_selectedIndex == null) return;
    final selectedLangId = _languages[_selectedIndex!]['id'].toString();

    debugPrint('1. Vai iniciar a chamada ao provider...');

    try {
      await ref
          .read(languageSelectionProvider.notifier)
          .selectInitialLanguage(selectedLangId);
      debugPrint('2. Chamada ao provider concluída!');
    } catch (e) {
      debugPrint('Erro apanhado no catch: $e');
    }

    if (!mounted) return;

    final state = ref.read(languageSelectionProvider);

    debugPrint('3. Estado atual: ${state.runtimeType}');

    if (!state.hasError) {
      debugPrint('4. A tentar navegar para /home...');
      Navigator.pushReplacementNamed(context, '/home');
    } else {
      debugPrint('Erro no estado: ${state.error}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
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

                // Lista de botões usando o index local
                ...List.generate(_languages.length, (index) {
                  final lang = _languages[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: LanguageButton(
                      name: lang['name'] as String,
                      iconPath: lang['icon'] as String,
                      isSelected: _selectedIndex == index,
                      onTap: () {
                        setState(() {
                          _selectedIndex = index;
                        });
                      },
                    ),
                  );
                }),

                const SizedBox(height: 80),
                // Botão de submissão
                CustomButton(
                  text: 'Start Learning',
                  width: 327,
                  height: 45,
                  buttonColor: const Color(0xFFFFD647),
                  textColor: const Color(0xFF00346F),
                  onPressed: (_selectedIndex == null) ? null : _onStartLearning,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
