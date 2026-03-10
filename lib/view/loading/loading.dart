import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LoadingPageView extends StatelessWidget {
  const LoadingPageView({super.key});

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
                width: 296,
                height: 95,
              ),
              const SizedBox(height: 24),
              Text(
                'Find Unity in Code',
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  color: Color.fromARGB(234, 255, 255, 255),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
