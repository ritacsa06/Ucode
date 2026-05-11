import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ucode/providers/completed_progress_provider.dart';
import 'package:ucode/providers/all_user_languages_provider.dart';
import 'package:ucode/providers/logout_cleanup.dart';
import 'package:ucode/providers/user_data_provider.dart';
import 'package:ucode/services/auth_service.dart';
import 'package:ucode/services/user_cache_service.dart';
import 'package:ucode/widgets/custom_button.dart';
import 'package:ucode/view/profile/widgets/percentage_bar.dart';

class ProfileView extends ConsumerWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(userDataProvider);
    final userLanguagesAsync = ref.watch(allUserLanguagesProvider);

    return userAsync.when(
      error: (error, stack) => Center(child: Text('Erro: $error')),
      loading: () => const Center(child: CircularProgressIndicator()),
      data: (userData) => userLanguagesAsync.when(
        error: (error, stack) => Center(child: Text('Erro: $error')),
        loading: () => const Center(child: CircularProgressIndicator()),
        data: (userLanguages) => Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            backgroundColor: const Color.fromRGBO(24, 59, 110, 1),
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
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 16,
                ),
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
                            userData.username,
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontSize: 25,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            userData.email,
                            style: GoogleFonts.poppins(
                              color: Colors.white70,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 14),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: userLanguages.map((lang) {
                              final icons = {
                                'Python': 'assets/icon/python.png',
                                'C++': 'assets/icon/cpp.png',
                                'HTML': 'assets/icon/HTML.png',
                              };
                              final icon = icons[lang];
                              if (icon == null) return const SizedBox.shrink();
                              return Padding(
                                padding: const EdgeInsets.only(right: 11),
                                child: Image.asset(icon, width: 25, height: 25),
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      ref
                          .watch(completedProgressProvider)
                          .when(
                            data: (completion) => Center(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      PercentageBar(
                                        width: 173,
                                        height: 12,
                                        borderRadius: 20,
                                        progress: completion.percent,
                                      ),
                                      const SizedBox(width: 10),
                                      Text(
                                        completion.label,
                                        style: GoogleFonts.poppins(
                                          color: Colors.white,
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            loading: () => Center(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: const [
                                      PercentageBar(
                                        width: 173,
                                        height: 12,
                                        borderRadius: 20,
                                        progress: 0,
                                      ),
                                      SizedBox(width: 10),
                                      Text(
                                        '0%',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    'Loading completion data...',
                                    style: GoogleFonts.poppins(
                                      color: Colors.white70,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            error: (error, stack) => Center(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: const [
                                      PercentageBar(
                                        width: 173,
                                        height: 12,
                                        borderRadius: 20,
                                        progress: 0,
                                      ),
                                      SizedBox(width: 10),
                                      Text(
                                        '0%',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    'Failed to load completion data',
                                    style: GoogleFonts.poppins(
                                      color: Colors.redAccent,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 28),
                          CustomButton(
                            text: 'Log Out',
                            width: double.infinity,
                            height: 40,
                            buttonColor: const Color.fromARGB(255, 225, 110, 9),
                            textColor: Colors.white,
                            onPressed: () async {
                              await AuthService().signOut();
                              final userCache = UserCacheService();
                              await userCache.clearUserData();
                              clearAppProvidersOnLogout(ref);
                              Navigator.pushReplacementNamed(
                                // ignore: use_build_context_synchronously
                                context,
                                "/welcome",
                              );
                            },
                          ),
                          const SizedBox(height: 20),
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
                                        // TODO: delete account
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
                          const SizedBox(height: 8),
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
      ),
    );
  }
}
