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
import 'package:ucode/view/profile/widgets/conquest_section.dart';
import 'package:ucode/widgets/custom_button.dart';
import 'package:ucode/view/profile/widgets/percentage_bar.dart';
import 'package:ucode/providers/user_badge_provider.dart';
import 'package:ucode/widgets/staggered_dots_wave.dart';

class ProfileView extends ConsumerWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(userDataProvider);
    final userLanguagesAsync = ref.watch(allUserLanguagesProvider);

    return userAsync.when(
      error: (error, stack) => Center(child: Text('Erro: $error')),
      loading: () => const StaggeredDotsWave(),
      data: (userData) => userLanguagesAsync.when(
        error: (error, stack) => Center(child: Text('Erro: $error')),
        loading: () => const StaggeredDotsWave(),
        data: (userLanguages) {
          // Escuta as conquistas passando o ID correto do utilizador atual
          final badgesAsync = ref.watch(userBadgesProvider(userData.id));

          return Scaffold(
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
                    onPressed: () => Navigator.pushNamed(context, '/settings'),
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
                            // --- AVATAR E INFOS DO UTILIZADOR ---
                            Container(
                              width: 150,
                              height: 150,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: Color(0xFFF5A623),
                              ),
                              child: CircleAvatar(
                                backgroundColor: Colors.transparent,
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
                            if (userData.bio != null &&
                                userData.bio!.isNotEmpty)
                              Text(
                                userData.bio!,
                                style: GoogleFonts.poppins(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            Text(
                              '${userData.age != null ? '${userData.age} years old' : ''}${(userData.age != null && userData.country != null) ? ' - ' : ''}${userData.country ?? ''}',
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.w400,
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

                            // --- ÍCONES DAS LINGUAGENS ATIVAS ---
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: userLanguages.map((lang) {
                                final icons = {
                                  'Python': 'assets/icon/python.png',
                                  'C++': 'assets/icon/cpp.png',
                                  'HTML': 'assets/icon/HTML.png',
                                };
                                final icon = icons[lang];
                                if (icon == null) {
                                  return const SizedBox.shrink();
                                }
                                return Padding(
                                  padding: const EdgeInsets.only(right: 11),
                                  child: Image.asset(
                                    icon,
                                    width: 25,
                                    height: 25,
                                  ),
                                );
                              }).toList(),
                            ),
                            const SizedBox(height: 12),

                            // --- BARRA DE PROGRESSO TOTAL ---
                            ref
                                .watch(completedProgressProvider)
                                .when(
                                  loading: () => _buildProgressBar(0, '0%'),
                                  error: (_, _) => _buildProgressBar(0, '0%'),
                                  data: (comp) => _buildProgressBar(
                                    comp.percent,
                                    comp.label,
                                  ),
                                ),
                            const SizedBox(height: 28),

                            // --- CABEÇALHO DE CONQUISTAS ---
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                'Conquests',
                                style: GoogleFonts.poppins(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),

                            // --- RENDERIZAÇÃO DAS LINHAS DE CONQUISTAS FILTRADAS ---
                            badgesAsync.when(
                              loading: () => const Center(
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                ),
                              ),
                              error: (err, _) => Text(
                                'Erro ao carregar medalhas: $err',
                                style: const TextStyle(color: Colors.red),
                              ),
                              data: (allBadges) {
                                // Filtra as medalhas baseando-se no início do campo 'condition'
                                final cppBadges = allBadges
                                    .where(
                                      (b) => b.condition
                                          .toLowerCase()
                                          .startsWith('cpp'),
                                    )
                                    .toList();
                                final pythonBadges = allBadges
                                    .where(
                                      (b) => b.condition
                                          .toLowerCase()
                                          .startsWith('python'),
                                    )
                                    .toList();
                                final htmlBadges = allBadges
                                    .where(
                                      (b) => b.condition
                                          .toLowerCase()
                                          .startsWith('html'),
                                    )
                                    .toList();

                                return Column(
                                  children: [
                                    ConquestsSection(
                                      title: 'C++',
                                      unlockedBadges: cppBadges,
                                    ),
                                    const SizedBox(height: 20),
                                    ConquestsSection(
                                      title: 'Python',
                                      unlockedBadges: pythonBadges,
                                    ),
                                    const SizedBox(height: 20),
                                    ConquestsSection(
                                      title: 'HTML',
                                      unlockedBadges: htmlBadges,
                                    ),
                                  ],
                                );
                              },
                            ),

                            const SizedBox(height: 32),

                            // --- BOTÃO LOGOUT ---
                            CustomButton(
                              key: const Key('logoutButton'),
                              text: 'Log Out',
                              width: double.infinity,
                              height: 40,
                              buttonColor: const Color.fromARGB(
                                255,
                                225,
                                110,
                                9,
                              ),
                              textColor: Colors.white,
                              onPressed: () async {
                                await AuthService().signOut();
                                final userCache = UserCacheService();
                                await userCache.clearUserData();
                                clearAppProvidersOnLogout(ref);
                                if (context.mounted) {
                                  Navigator.pushReplacementNamed(
                                    context,
                                    "/welcome",
                                  );
                                }
                              },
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
        },
      ),
    );
  }

  // Widget auxiliar para evitar código duplicado na barra de progresso
  Widget _buildProgressBar(double progress, String label) {
    return Center(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          PercentageBar(
            width: 173,
            height: 12,
            borderRadius: 20,
            progress: progress,
          ),
          const SizedBox(width: 10),
          Text(
            label,
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
