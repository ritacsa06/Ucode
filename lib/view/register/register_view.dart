import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ucode/providers/register_provider.dart';
import 'package:ucode/widgets/custom_text_field.dart';
import 'package:ucode/view/register/widgets/error_message.dart';
import 'package:ucode/widgets/custom_button.dart';

class RegisterPageView extends ConsumerStatefulWidget {
  const RegisterPageView({super.key});

  @override
  ConsumerState<RegisterPageView> createState() => _RegisterPageState();
}

class _RegisterPageState extends ConsumerState<RegisterPageView> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  String? errorMessage;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    nameController.addListener(_updateButtonState);
    emailController.addListener(_updateButtonState);
    passwordController.addListener(_updateButtonState);
  }

  void _updateButtonState() {
    setState(() {});
  }

  bool get _isFormFilled =>
      nameController.text.isNotEmpty &&
      emailController.text.isNotEmpty &&
      passwordController.text.isNotEmpty;

  void showError(String message) {
    setState(() {
      errorMessage = message;
    });
    Future.delayed(Duration(seconds: 2), () {
      if (mounted) setState(() => errorMessage = null);
    });
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<AsyncValue<void>>(registerProvider, (previous, next) {
      if (next.hasError) showError(next.error.toString());
      if (!next.isLoading &&
          !next.hasError &&
          next.hasValue &&
          previous?.isLoading == true) {
        Navigator.pushReplacementNamed(context, '/select_language');
      }
    });
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/darkerBackground.png'),
            fit: BoxFit.cover, // cobre o ecrã todo
          ),
        ),
        child: Center(
          child: Stack(
            fit: StackFit.expand,
            children: [
              SingleChildScrollView(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom + 24,
                ),
                child: Column(
                  children: [
                    SizedBox(height: 80),
                    // logo, textfields, botão...
                    Image.asset(
                      'assets/icon/WritingLogo.png',
                      width: 290,
                      height: 72,
                    ),
                    SizedBox(height: 120),
                    Text(
                      "Let's get to know you!",
                      style: GoogleFonts.poppins(
                        fontSize: 20,
                        color: Color.fromARGB(234, 255, 255, 255),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 40),
                    CustomTextField(
                      key: const Key('nameField'),
                      hintText: 'your name',
                      controller: nameController,
                    ),
                    SizedBox(height: 24),
                    CustomTextField(
                      key: const Key('emailField'),
                      hintText: 'your email',
                      controller: emailController,
                    ),
                    SizedBox(height: 24),
                    CustomTextField(
                      key: const Key('passwordField'),
                      hintText: 'choose a password',
                      controller: passwordController,
                      obscureText: true,
                    ),
                    SizedBox(height: 72),
                    CustomButton(
                      key: const Key('subitButton'),
                      text: 'Register!',
                      width: 290,
                      height: 45,
                      buttonColor: _isFormFilled
                          ? Color.fromRGBO(255, 214, 71, 1.0)
                          : Color.fromRGBO(128, 127, 127, 1),
                      textColor: _isFormFilled
                          ? Color.fromRGBO(50, 84, 131, 1.0)
                          : Color.fromRGBO(65, 64, 64, 1),
                      onPressed: _isFormFilled
                          ? () async {
                              final name = nameController.text.trim();
                              final email = emailController.text.trim();
                              final password = passwordController.text.trim();

                              ref
                                  .read(registerProvider.notifier)
                                  .register(name, email, password);

                              Navigator.pushReplacementNamed(
                                context,
                                '/select_language',
                              );
                            }
                          : () {
                              showError('Please fill all the forms');
                            },
                    ),
                    SizedBox(height: 40),
                    Center(
                      child: Text(
                        'Have an account already?',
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
                            Navigator.pushReplacementNamed(context, '/login'),
                        child: Text(
                          'Login here',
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
              if (errorMessage != null)
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: ErrorMessage(text: errorMessage!),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
