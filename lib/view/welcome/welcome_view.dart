import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ucode/widgets/custom_button.dart';

class WelcomeView extends StatelessWidget {
  const WelcomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/darkerBackground.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(height: 360),
              Image.asset(
                'assets/icon/WritingLogo.png',
                width: 290,
                height: 94,
              ),
              SizedBox(height: 32),
              Text(
                'Find Unity in Code',
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 150),
              CustomButton(
                text: 'Sign In',
                width: 290,
                height: 45,
                buttonColor: Color.fromRGBO(255, 214, 71, 1.0),
                textColor: Color.fromRGBO(50, 84, 131, 1.0),
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/login');
                },
              ),
              SizedBox(height: 20),
              Text(
                'Don’t have an account yet?',
                style: GoogleFonts.poppins(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              TextButton(
                key: const Key('registerButton'),
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/register');
                },
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Text(
                  'Register here',
                  style: GoogleFonts.poppins(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: Color.fromRGBO(240, 154, 33, 1.0),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
