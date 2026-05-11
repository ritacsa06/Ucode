import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ucode/widgets/custom_button.dart';
import 'package:ucode/providers/user_data_provider.dart';

class ProfileView extends ConsumerWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(userDataProvider);

    return user.when(
      data: (userData) => Scaffold(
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

                  Center(
                    child: Column(
                      children: [
                        Container(
                          width: 150,
                          height: 150,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color(0xFFF5A623),
                          ),
                          child: CircleAvatar(
                            child: SvgPicture.asset(
                              userData.avatar,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Name',
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),

                        Text(
                          'user.email@gmail.com',
                          style: GoogleFonts.poppins(
                            color: Colors.white70,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 14),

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
                          width: double.infinity,
                          height: 40,
                          buttonColor: const Color.fromARGB(255, 225, 110, 9),
                          textColor: Colors.white,
                          onPressed: () {},
                        ),
                        SizedBox(height: 20),
                        /*
                        CustomButton(
                          text: 'Delete Account',
                          width: double.infinity,
                          height: 40,
                          buttonColor: const Color.fromARGB(255, 154, 5, 5),
                          textColor: Colors.white,
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                backgroundColor: const Color(0xFF1A2A4A),
                                title: Text(
                                  'Are you sure you want to delete your account?',
                                  style: GoogleFonts.poppins(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                content: Text(
                                  'This action cannot be undone.',
                                  style: GoogleFonts.poppins(
                                    color: Colors.white70,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(context),
                                    child: Text(
                                      'Cancel',
                                      style: GoogleFonts.poppins(
                                        color: Colors.white70,
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      // Handle delete account logic
                                    },
                                    child: Text(
                                      'Delete',
                                      style: GoogleFonts.poppins(
                                        color: Colors.white,
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                        SizedBox(height: 8),
                        Text(
                          'All your personal data and progress will be lost',
                          style: GoogleFonts.poppins(
                            color: Colors.white70,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        */
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (error, stack) =>
          Scaffold(body: Center(child: Text('Erro: $error'))),
    );
  }
}
