import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ucode/providers/current_language_provider.dart';
import 'package:ucode/providers/user_data_provider.dart';
import 'package:ucode/providers/user_settings_provider.dart';
import 'package:ucode/widgets/custom_button.dart';

class SettingsView extends ConsumerStatefulWidget {
  const SettingsView({super.key});

  @override
  ConsumerState<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends ConsumerState<SettingsView> {
  final TextEditingController _usernameController = TextEditingController();
  bool _initialized = false;

  @override
  void dispose() {
    _usernameController.dispose();
    super.dispose();
  }

  Future<void> _saveUsername() async {
    try {
      await ref
          .read(userSettingsProvider.notifier)
          .updateUsername(_usernameController.text);

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profile updated successfully')),
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(error.toString())));
    }
  }

  @override
  Widget build(BuildContext context) {
    final userAsync = ref.watch(userDataProvider);
    final languageAsync = ref.watch(currentLanguageProvider);
    final savingState = ref.watch(userSettingsProvider);

    return userAsync.when(
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (error, stack) => Scaffold(
        appBar: AppBar(title: const Text('Settings')),
        body: Center(child: Text('Erro: $error')),
      ),
      data: (userData) {
        if (!_initialized) {
          _usernameController.text = userData.username;
          _initialized = true;
        }

        return Scaffold(
          backgroundColor: const Color.fromRGBO(9, 18, 31, 1.0),
          appBar: AppBar(
            backgroundColor: const Color.fromRGBO(24, 59, 110, 1),
            title: Text(
              'Settings',
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
          body: Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/lighterBackground.png'),
                fit: BoxFit.cover,
              ),
            ),
            child: SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Personal Data',
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Username',
                      style: GoogleFonts.poppins(color: Colors.white),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _usernameController,
                      style: GoogleFonts.poppins(color: Colors.white),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: const Color.fromRGBO(24, 59, 110, 0.7),
                        hintText: 'Enter your username',
                        hintStyle: GoogleFonts.poppins(color: Colors.white70),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Email',
                      style: GoogleFonts.poppins(color: Colors.white),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 16,
                      ),
                      decoration: BoxDecoration(
                        color: const Color.fromRGBO(24, 59, 110, 0.55),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        userData.email,
                        style: GoogleFonts.poppins(color: Colors.white70),
                      ),
                    ),
                    const SizedBox(height: 20),
                    languageAsync.when(
                      loading: () => const SizedBox.shrink(),
                      error: (error, stack) => const SizedBox.shrink(),
                      data: (lang) => Text(
                        'Current language: ${lang.name}',
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    CustomButton(
                      text: savingState.isLoading
                          ? 'Saving...'
                          : 'Save changes',
                      width: double.infinity,
                      height: 44,
                      buttonColor: const Color.fromRGBO(255, 214, 71, 1.0),
                      textColor: const Color.fromRGBO(50, 84, 131, 1.0),
                      onPressed: savingState.isLoading ? null : _saveUsername,
                    ),
                    const SizedBox(height: 12),
                    CustomButton(
                      text: 'Change avatar',
                      width: double.infinity,
                      height: 44,
                      buttonColor: Colors.white,
                      textColor: const Color.fromRGBO(50, 84, 131, 1.0),
                      onPressed: () {
                        Navigator.pushNamed(
                          context,
                          '/select_avatar',
                          arguments: (avatarPath: userData.avatar),
                        );
                      },
                    ),
                    const SizedBox(height: 12),
                    CustomButton(
                      text: 'Change language',
                      width: double.infinity,
                      height: 44,
                      buttonColor: Colors.white,
                      textColor: const Color.fromRGBO(50, 84, 131, 1.0),
                      onPressed: () {
                        Navigator.pushNamed(
                          context,
                          '/select_language',
                          arguments: (language: languageAsync.value),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
