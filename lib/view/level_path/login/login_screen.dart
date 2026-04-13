import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:ucode/view/level_path/login/widgets/error_message.dart';
import 'package:ucode/view/level_path/login/widgets/custom_text_field.dart';

class LoginScreen extends StatefulWidget {
  final Widget Function() onLoginSuccess;

  const LoginScreen({super.key, required this.onLoginSuccess});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      setState(() => _errorMessage = 'Please enter your email and password.');
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      await Supabase.instance.client.auth.signInWithPassword(
        email: email,
        password: password,
      );

      if (!mounted) return;

      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => widget.onLoginSuccess()),
      );
    } on AuthException catch (e) {
      if (!mounted) return;

      final message = switch (e.statusCode) {
        '400' => 'Incorrect password. Please try again.',
        '422' => 'Invalid email format.',
        _ => switch (e.message.toLowerCase()) {
            String m when m.contains('invalid login credentials') =>
              'Incorrect password. Please try again.',
            String m when m.contains('user not found') =>
              'No account found with that email.',
            String m when m.contains('email not confirmed') =>
              'Please verify your email address before logging in.',
            String m when m.contains('too many requests') =>
              'Too many attempts. Please wait a moment and try again.',
            _ => 'Login failed. Please try again.',
          },
      };

      setState(() => _errorMessage = message);
    } catch (e) {
      if (!mounted) return;
      setState(() => _errorMessage = 'An unexpected error occurred. Please try again.');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/darkerBackground.png'),
                fit: BoxFit.cover,
              ),
            ),
            child: SafeArea(
              child: Column(
                children: [
                  const SizedBox(height: 100),
                  Image.asset('assets/icon/WritingLogo.png', height: 60),
                  Expanded(
                    child: Center(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(28, 24, 28, 24),
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 420),
                          child: Column(
                            children: [
                              Text(
                                "It's good to see you again!",
                                textAlign: TextAlign.center,
                                style: GoogleFonts.poppins(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 50),
                              CustomTextField(
                                hintText: 'email',
                                keyboardType: TextInputType.emailAddress,
                                controller: _emailController,
                                onChanged: (_) =>
                                    setState(() => _errorMessage = null),
                              ),
                              const SizedBox(height: 10),
                              CustomTextField(
                                hintText: 'password',
                                obscureText: true,
                                controller: _passwordController,
                                onChanged: (_) =>
                                    setState(() => _errorMessage = null),
                              ),
                              const SizedBox(height: 40),
                              SizedBox(
                                width: 350,
                                height: 60,
                                child: ElevatedButton(
                                  onPressed: _isLoading ? null : _handleLogin,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFFE7C24F),
                                    foregroundColor: const Color(0xFF1A2A4A),
                                    disabledBackgroundColor:
                                        const Color(0xFFE7C24F)
                                            .withValues(alpha: 0.6),
                                    elevation: 0,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(38),
                                    ),
                                  ),
                                  child: _isLoading
                                      ? const SizedBox(
                                          width: 22,
                                          height: 22,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2.5,
                                            color: Color(0xFF1A2A4A),
                                          ),
                                        )
                                      : Text(
                                          'Login',
                                          style: GoogleFonts.poppins(
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (_errorMessage != null)
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: ErrorMessage(text: _errorMessage!),
            ),
        ],
      ),
    );
  }
}