import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ucode/view/register/widgets/error_message.dart';
import 'package:ucode/view/register/widgets/custom_text_field.dart';
import 'package:ucode/widgets/custom_button.dart';

class LoginScreen extends StatefulWidget {
  final Widget Function() onLoginSuccess;

  const LoginScreen({super.key, required this.onLoginSuccess});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    _emailController.addListener(_onTextChanged);
    _passwordController.addListener(_onTextChanged);
  }

  void _onTextChanged() {
    setState(() {
      if (errorMessage != null) {
        errorMessage = null;
      }
    });
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void showError(String message) {
    setState(() {
      errorMessage = message;
    });
    Future.delayed(Duration(seconds: 2), () {
      if (mounted) setState(() => errorMessage = null);
    });
  }

  bool get _isFormFilled =>
      _emailController.text.isNotEmpty && _passwordController.text.isNotEmpty;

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
                  Image.asset(
                    'assets/icon/WritingLogo.png',
                    width: 290,
                    height: 72,
                  ),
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
                                controller: _emailController,
                              ),
                              const SizedBox(height: 10),
                              CustomTextField(
                                hintText: 'password',
                                obscureText: true,
                                controller: _passwordController,
                              ),
                              const SizedBox(height: 40),
                              CustomButton(
                                text: 'Login',
                                width: 290,
                                height: 45,
                                buttonColor: _isFormFilled
                                    ? Color.fromRGBO(255, 214, 71, 1.0)
                                    : Color.fromRGBO(128, 127, 127, 1),
                                textColor: _isFormFilled
                                    ? Color.fromRGBO(50, 84, 131, 1.0)
                                    : Color.fromRGBO(65, 64, 64, 1),
                                onPressed: _isFormFilled
                                    ? () {
                                        showError('Please fill all the forms');
                                      }
                                    : () {
                                        showError(
                                          'Please fill in all the forms',
                                        );
                                      },
                              ),
                              SizedBox(height: 40),
                              Center(
                                child: Text(
                                  'Don’t have an account yet?',
                                  style: GoogleFonts.poppins(
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                              Center(
                                child: TextButton(
                                  key: const Key('register_button'),
                                  onPressed: () =>
                                      Navigator.pushNamed(context, '/register'),
                                  child: Text(
                                    'Register here',
                                    style: GoogleFonts.poppins(
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                      color: Color.fromRGBO(255, 214, 71, 1.0),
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
          if (errorMessage != null)
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: ErrorMessage(text: errorMessage!),
            ),
        ],
      ),
    );
  }
}
