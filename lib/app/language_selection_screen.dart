import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ucode/app/main_screen.dart';

class LanguageSelectionScreen extends StatefulWidget {
  const LanguageSelectionScreen({super.key});

  @override
  State<LanguageSelectionScreen> createState() =>
      _LanguageSelectionScreenState();
}

class _LanguageSelectionScreenState extends State<LanguageSelectionScreen> {
  String? _selectedLanguage;

  final List<Map<String, dynamic>> _languages = [
    {
      'name': 'Python',
      'icon': 'assets/icon/python.png',
    },
    {
      'name': 'C++',
      'icon': 'assets/icon/cpp.png',
    },
    {
      'name': 'HTML',
      'icon': 'assets/icon/HTML.png',
    },
  ];

  Future<void> _onStartLearning() async {
    if (_selectedLanguage == null) return;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('language_selected', true);
    await prefs.setString('selected_language', _selectedLanguage!);

    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const MainScreen()),
    );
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
            colors: [
              Color(0xFF1A3A6B),
              Color(0xFF0D7A6B),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Column(
              children: [
                const SizedBox(height: 32),

                // Logo + Profile icon
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Image.asset(
                      'assets/icon/WritingLogo.png',
                      height: 40,
                    ),
                    Image.asset(
                      'assets/images/avatar.png',
                      height: 40,
                      width: 40,
                    ),
                  ],
                ),

                const SizedBox(height: 60),

                // Title
                const Text(
                  'Please select a language\nto start your journey!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    height: 1.4,
                  ),
                ),

                const SizedBox(height: 60),

                // Language options
                ..._languages.map((lang) => _LanguageButton(
                      name: lang['name'] as String,
                      iconPath: lang['icon'] as String,
                      isSelected: _selectedLanguage == lang['name'],
                      onTap: () {
                        setState(() {
                          _selectedLanguage = lang['name'] as String;
                        });
                      },
                    )),

                const Spacer(),

                // Start Learning button
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed:
                        _selectedLanguage != null ? _onStartLearning : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      disabledBackgroundColor: Colors.white54,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(40),
                      ),
                      elevation: 0,
                    ),
                    child: Text(
                      'Start Learning',
                      style: TextStyle(
                        color: _selectedLanguage != null
                            ? const Color(0xFF1A3A6B)
                            : Colors.grey,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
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

class _LanguageButton extends StatelessWidget {
  final String name;
  final String iconPath;
  final bool isSelected;
  final VoidCallback onTap;

  const _LanguageButton({
    required this.name,
    required this.iconPath,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.only(bottom: 20),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFF2A4A8A)
              : const Color(0xFF1A2A4A),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? Colors.white54
                : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              name,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            Image.asset(
              iconPath,
              width: 32,
              height: 32,
              errorBuilder: (_, __, ___) => const SizedBox(width: 32),
            ),
          ],
        ),
      ),
    );
  }
}