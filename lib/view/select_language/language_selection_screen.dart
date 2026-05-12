import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ucode/model/language_model.dart';
import 'package:ucode/providers/all_user_languages_provider.dart';
import 'package:ucode/providers/current_language_provider.dart';
import 'package:ucode/providers/current_user_level_provider.dart';
import 'package:ucode/providers/language_selection_provider.dart';
import 'package:ucode/view/select_language/widgets/language_button.dart';
import 'package:ucode/widgets/custom_button.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LanguageSelectionScreen extends ConsumerStatefulWidget {
  final LanguageModel? language;

  const LanguageSelectionScreen({super.key, this.language});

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

  @override
  void initState() {
    super.initState();
    // Se uma linguagem foi passada, pré-selecionar
    if (widget.language != null) {
      _selectedIndex = _languages.indexWhere(
        (lang) => lang['name'] == widget.language!.name,
      );
    }
  }

  Future<void> _onStartLearning() async {
    ref.invalidate(currentLanguageProvider);
    ref.invalidate(currentUserLevelProvider);
    ref.invalidate(allUserLanguagesProvider);

    if (_selectedIndex == null) return;
    final selectedLangId = _languages[_selectedIndex!]['id'].toString();

    try {
      await ref
          .read(languageSelectionProvider.notifier)
          .selectInitialLanguage(selectedLangId);
    } catch (e) {
      debugPrint('Erro apanhado no catch: $e');
    }

    if (!mounted) return;

    final state = ref.read(languageSelectionProvider);

    if (!state.hasError) {
      if (widget.language == null) {
        Navigator.pushReplacementNamed(context, '/select_avatar');
      } else {
        Navigator.pushReplacementNamed(context, '/home');
      }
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
                  widget.language == null
                      ? 'Please select a language\nto start your journey!'
                      : 'Please select a language\nto continue learning!',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 60),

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
                CustomButton(
                  text: widget.language == null
                      ? 'Start Learning'
                      : 'Change Language',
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
