import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ucode/providers/all_levels_provider.dart';
import 'package:ucode/providers/current_language_provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ucode/providers/current_user_level_provider.dart';
import 'package:ucode/view/level_path/widgets/button.dart';
import 'package:ucode/widgets/app_bar.dart';

class LevelPathView extends ConsumerStatefulWidget {
  const LevelPathView({super.key});

  @override
  ConsumerState<LevelPathView> createState() => _LevelPathViewState();

  static String getLanguageIcon(String language) {
    switch (language) {
      case 'Python':
        return 'assets/icon/python.png';
      case 'C++':
        return 'assets/icon/cpp.png';
      case 'HTML':
        return 'assets/icon/HTML.png';
      default:
        return 'assets/icon/python.png';
    }
  }
}

class _LevelPathViewState extends ConsumerState<LevelPathView> {
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentLanguageAsync = ref.watch(currentLanguageProvider);
    final currentLevelAsync = ref.watch(currentUserLevelProvider);

    return currentLanguageAsync.when(
      loading: () => Image.asset('assets/images/snakeBackground.png'),
      error: (err, stack) => Scaffold(body: Center(child: Text('ERRO: $err'))),
      data: (language) {
        final languageName = language.name;
        final levelsListAsync = ref.watch(allLevelsProvider(language.id));

        return currentLevelAsync.when(
          loading: () => Image.asset('assets/images/snakeBackground.png'),
          error: (err, stack) =>
              Scaffold(body: Center(child: Text('ERRO: $err'))),
          data: (currentLevel) {
            return levelsListAsync.when(
              loading: () => Image.asset('assets/images/snakeBackground.png'),
              error: (err, stack) =>
                  Scaffold(body: Center(child: Text('ERRO: $err'))),
              data: (allLevels) {
                return Scaffold(
                  extendBody: true,
                  appBar: CustomAppBar(),
                  body: Container(
                    width: double.infinity,
                    height: double.infinity,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage('assets/images/snakeBackground.png'),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: RefreshIndicator(
                      onRefresh: () async {
                        ref.invalidate(currentLanguageProvider);
                        ref.invalidate(currentUserLevelProvider);
                        ref.invalidate(allLevelsProvider(language.id));
                      },
                      child: ListView(
                        children: [
                          // --- Cabeçalho ---
                          Padding(
                            padding: const EdgeInsets.only(top: 14, left: 20),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: ElevatedButton(
                                onPressed: () {
                                  Navigator.pushReplacementNamed(
                                    context,
                                    '/select_language',
                                    arguments: (language: language),
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  padding: const EdgeInsets.all(10),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Image.asset(
                                        LevelPathView.getLanguageIcon(
                                          languageName,
                                        ),
                                        height: 20,
                                      ),
                                      const SizedBox(width: 14),
                                      Text(
                                        languageName,
                                        style: GoogleFonts.poppins(
                                          color: const Color.fromRGBO(
                                            28,
                                            69,
                                            56,
                                            1,
                                          ),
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
                          const SizedBox(height: 28),
                          Center(
                            child: Text(
                              'Ready to learn?',
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 24,
                              ),
                            ),
                          ),
                          const SizedBox(height: 28),

                          // --- LISTA DINÂMICA DE NÍVEIS ---
                          ...allLevels.map((levelItem) {
                            // Lógica de bloqueio e progresso
                            final bool isLocked =
                                levelItem.order > currentLevel.order;
                            final bool isCompleted =
                                levelItem.order < currentLevel.order;
                            final bool isCurrent =
                                levelItem.order == currentLevel.order;

                            // Lógica de alinhamento em "S"
                            Alignment align = Alignment.center;
                            if (levelItem.order % 4 == 2) {
                              align = const Alignment(-0.5, 0);
                            }
                            if (levelItem.order % 4 == 0) {
                              align = const Alignment(0.5, 0);
                            }

                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 20),
                              child: Align(
                                alignment: align,
                                child: Button(
                                  key: ValueKey(
                                    'levelButton-${levelItem.order}',
                                  ),
                                  level: levelItem.order,
                                  isCompleted: isCompleted,
                                  isCurrentLevel: isCurrent,
                                  onPressed: () {
                                    if (!isLocked) {
                                      Navigator.pushReplacementNamed(
                                        context,
                                        '/theory',
                                        // Passamos o objeto levelItem inteiro!
                                        arguments: (
                                          level: levelItem,
                                          language: language.name,
                                        ),
                                      );
                                    }
                                  },
                                ),
                              ),
                            );
                          }),
                          const SizedBox(height: 100),
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          },
        );
      },
    );
  }
}
