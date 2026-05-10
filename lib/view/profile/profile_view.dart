import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ucode/widgets/custom_button.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        backgroundColor: Color.fromRGBO(24, 59, 110, 1),
        elevation: 0,
        centerTitle: false,
        titleSpacing: 25,
        title: Image.asset(
          'assets/icon/WritingLogo.png',
          height: 30,
          fit: BoxFit.contain,
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 24),
            child: IconButton(
              icon: const Icon(
                Icons.settings_outlined,
                color: Colors.white,
                size: 26,
              ),
              onPressed: () {
                // TODO: Navigate to settings
              },
            ),
          ),
        ],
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
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Profile',
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 28),

                // Avatar + Info centered
                Center(
                  child: Column(
                    children: [
                      // Avatar circle
                      Container(
                        width: 150,
                        height: 150,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xFFF5A623),
                        ),
                        child: CircleAvatar(
                          child: SvgPicture.asset(
                            'assets/icon/bear.svg',
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      // Name
                      Text(
                        'Name',
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),

                      // Email
                      Text(
                        'user.email@gmail.com',
                        style: GoogleFonts.poppins(
                          color: Colors.white70,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 14),

                      // Language icons row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            'assets/icon/HTML.png',
                            width: 25,
                            height: 25,
                          ),
                          const SizedBox(width: 11),
                          Image.asset(
                            'assets/icon/python.png',
                            width: 25,
                            height: 25,
                          ),
                          const SizedBox(width: 11),
                          Image.asset(
                            'assets/icon/cpp.png',
                            width: 25,
                            height: 25,
                          ),
                        ],
                      ),
                      SizedBox(height: 28),
                      CustomButton(
                        text: 'Log Out',
                        width: 200,
                        height: 40,
                        buttonColor: const Color.fromARGB(255, 94, 27, 94),
                        textColor: Colors.white,
                        onPressed: null,
                      ),
                      SizedBox(height: 20),
                      CustomButton(
                        text: 'Delete Account',
                        width: 200,
                        height: 40,
                        buttonColor: const Color.fromARGB(255, 255, 0, 0),
                        textColor: Colors.white,
                        onPressed: null,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
