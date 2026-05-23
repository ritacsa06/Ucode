import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ucode/providers/current_language_provider.dart';
import 'package:ucode/providers/leaderboar_provider.dart';
import 'package:ucode/view/level_path/level_path_view.dart';
import 'package:ucode/widgets/app_bar.dart';
import 'package:ucode/widgets/staggered_dots_wave.dart'; // Onde está o getLanguageIcon

class RankingView extends ConsumerWidget {
  const RankingView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentLanguageAsync = ref.watch(currentLanguageProvider);

    return Scaffold(
      appBar: const CustomAppBar(color: Colors.transparent),
      extendBodyBehindAppBar: true,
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
          child: currentLanguageAsync.when(
            loading: () => const StaggeredDotsWave(),
            error: (err, stack) => Center(
              child: Text(
                'Erro ao carregar idioma atual',
                style: GoogleFonts.poppins(color: Colors.redAccent),
              ),
            ),
            data: (languageModel) {
              final leaderboardAsync = ref.watch(
                leaderboardProvider(languageModel.id),
              );

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // --- BOTÃO DE IDIOMA DINÂMICO ---
                  Padding(
                    padding: const EdgeInsets.only(top: 14, left: 20),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pushNamed(
                            context,
                            '/select_language',
                            arguments: (language: languageModel),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          padding: const EdgeInsets.all(10),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Image.asset(
                                LevelPathView.getLanguageIcon(
                                  languageModel.name,
                                ),
                                height: 20,
                              ),
                              const SizedBox(width: 14),
                              Text(
                                languageModel.name,
                                style: GoogleFonts.poppins(
                                  color: const Color.fromRGBO(28, 69, 56, 1),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),

                  // --- TÍTULO "RANKING" ---
                  Padding(
                    padding: const EdgeInsets.only(
                      top: 24,
                      left: 24,
                      bottom: 10,
                    ),
                    child: Text(
                      'Ranking',
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  // --- LISTA DO RANKING ---
                  Expanded(
                    child: leaderboardAsync.when(
                      loading: () => const StaggeredDotsWave(),
                      error: (err, stack) => Center(
                        child: Text(
                          'Erro ao carregar ranking',
                          style: GoogleFonts.poppins(color: Colors.redAccent),
                        ),
                      ),
                      data: (entries) {
                        if (entries.isEmpty) {
                          return Center(
                            child: Text(
                              'Nenhum dado encontrado',
                              style: GoogleFonts.poppins(color: Colors.white),
                            ),
                          );
                        }

                        return ListView.separated(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 10,
                          ),
                          itemCount: entries.length,
                          separatorBuilder: (context, index) => const Divider(
                            color: Color(0xFFF2C94C),
                            thickness: 1,
                            height: 32,
                          ),
                          itemBuilder: (context, index) {
                            final entry = entries[index];
                            final position = index + 1;

                            return Row(
                              children: [
                                // Posição
                                SizedBox(
                                  width: 35,
                                  child: Text(
                                    '$position',
                                    style: GoogleFonts.poppins(
                                      color: Colors.white,
                                      fontSize: 24,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),

                                // Avatar SVG do Utilizador
                                CircleAvatar(
                                  radius: 25,
                                  backgroundColor: Colors.transparent,
                                  child: SvgPicture.asset(
                                    entry.avatar ??
                                        'assets/avatars/default.svg',
                                    fit: BoxFit.contain,
                                  ),
                                ),
                                const SizedBox(width: 20),

                                // Nome e XP
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        entry.username,
                                        style: GoogleFonts.poppins(
                                          color: Colors.white,
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        'Total progress : ${entry.xp} XP',
                                        style: GoogleFonts.poppins(
                                          color: const Color.fromARGB(
                                            172,
                                            255,
                                            255,
                                            255,
                                          ),
                                          fontSize: 13,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
