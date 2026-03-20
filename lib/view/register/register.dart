import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ucode/view/register/widgets/custom_text_field.dart';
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

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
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
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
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
                hintText: 'your name',
                controller: nameController,
              ),
              SizedBox(height: 24),
              CustomTextField(
                hintText: 'your email',
                controller: emailController,
              ),
              SizedBox(height: 24),
              CustomTextField(
                hintText: 'choose a password',
                controller: passwordController,
                obscureText: true,
              ),
              SizedBox(height: 72),
              CustomButton(
                text: 'Start Learning!',
                width: 290,
                height: 45,
                onPressed: () async {
                  final name = nameController.text;
                  final email = emailController.text;
                  final password = passwordController.text;

                  if (name.isEmpty || email.isEmpty || password.isEmpty) {
                    print("error in text inputs");
                    return;
                  }

                  final supabase = Supabase.instance.client;

                  try {
                    final response = await supabase.auth.signUp(
                      email: email,
                      password: password,
                    );

                    final userId = response.user?.id;

                    await supabase.from('users').insert({
                      'id': userId,
                      'name': name,
                    });
                  } catch (error) {
                    print(error);
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
