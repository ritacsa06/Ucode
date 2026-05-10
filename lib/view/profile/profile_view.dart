import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        backgroundColor: const Color.transparent,
        elevation: 0,
        centerTitle: false,
        titleSpacing: 20,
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
                        width: 110,
                        height: 110,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xFFF5A623),
                        ),
                        child: ClipOval(
                          child: Image.asset(
                            'assets/images/avatar.png',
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
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),

                      // Email
                      Text(
                        'user.email@gmail.com',
                      style: GoogleFonts.poppins(
                        color: Colors.white70,
                        fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 14),

                      // Language icons row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset('assets/icon/HTML.png', width: 36, height: 36),
                          const SizedBox(width: 8),
                          Image.asset('assets/icon/python.png', width: 36, height: 36),
                          const SizedBox(width: 8),
                          Image.asset('assets/icon/cpp.png', width: 36, height: 36),
                        ],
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