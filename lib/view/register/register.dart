import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ucode/view/register/widgets/custom_text_field.dart';
import 'package:ucode/view/register/widgets/error_message.dart';
import 'package:ucode/widgets/custom_button.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class RegisterPageView extends StatefulWidget {
  const RegisterPageView({super.key});

  @override
  State<RegisterPageView> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPageView> {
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
                      text: 'Start Learning!',
                      width: 290,
                      height: 45,
                      buttonColor: _isFormFilled
                          ? Color.fromRGBO(255, 214, 71, 1.0)
                          : Color.fromRGBO(201, 201, 201, 1.0),
                      textColor: _isFormFilled
                          ? Color.fromRGBO(50, 84, 131, 1.0)
                          : Color.fromRGBO(117, 117, 117, 1.0),
                      onPressed: () async {
                        final name = nameController.text;
                        final email = emailController.text;
                        final password = passwordController.text;

                        if (name.isEmpty || email.isEmpty || password.isEmpty) {
                          setState(() {
                            showError('Please fill in all fields');
                          });
                          return;
                        }

                        final supabase = Supabase.instance.client;

                        try {
                          final response = await supabase.auth.signUp(
                            email: email,
                            password: password,
                          );

                          if (response.user != null) {
                            final userId = response.user?.id;

                            await supabase.from('users').insert({
                              'id': userId,
                              'name': name,
                            });
                          } else {
                            setState(() {
                              showError('Error creating the account');
                            });
                          }
                        } on AuthApiException catch (error) {
                          setState(() {
                            if (error.code == 'user_already_exists') {
                              showError('Email already registred');
                            } else {
                              showError('Error creating the account');
                            }
                          });
                        } catch (error) {
                          setState(() {
                            showError('Unexpected error');
                          });
                        }
                      },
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
