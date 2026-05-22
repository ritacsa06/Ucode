import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ucode/providers/ranking_provider.dart';
import 'package:ucode/providers/user_provider.dart';
import 'package:ucode/widgets/app_bar.dart';

class RankingView extends ConsumerStatefulWidget {
  const RankingView({super.key});

  @override
  ConsumerState<RankingView> createState() => _RankingViewState();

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

class _RankingViewState extends ConsumerState<RankingView> {
  String currentLanguageName = 'Python';
  String languageId = 'c56f96a0-1085-46ad-ac21-88754b0d0bf6';

  @override
  Widget build(BuildContext context) {
    final rankingAsync = ref.watch(rankingProvider(languageId));
    return Scaffold(
      extendBody: true,
      appBar: const CustomAppBar(),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/snakeBackground.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: rankingAsync.when(
          loading: () => const Center(
            child: CircularProgressIndicator(color: Colors.white),
          ),
          error: (error, stackTrace) => Center(
            child: Text(
              'Erro: $error',
              style: const TextStyle(color: Colors.white),
            ),
          ),
          data: (rankingList) {
            final List<String> usersIds = rankingList.map((u) => u.id).toList();
            final usersInfoAsync = ref.watch(userProvider(usersIds));

            return usersInfoAsync.when(
              loading: () => const Center(
                child: CircularProgressIndicator(color: Colors.white),
              ),
              error: (error, stackTrace) => Center(
                child: Text(
                  'Erro: $error',
                  style: const TextStyle(color: Colors.white),
                ),
              ),
              data: (usersProfiles) {
                return ListView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 14,
                  ),
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Image.asset(
                              RankingView.getLanguageIcon(currentLanguageName),
                              height: 20,
                            ),
                            const SizedBox(width: 14),
                            Text(
                              currentLanguageName,
                              style: GoogleFonts.poppins(
                                color: const Color.fromRGBO(28, 69, 56, 1),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 28),
                    Center(
                      child: Text(
                        'Ranking',
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 24,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    ...List.generate(usersProfiles.length, (index) {
                      final user = usersProfiles[index];
                      return Row(
                        children: [
                          Text(
                            (index + 1).toString(),
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                            ),
                          ),
                          Image.asset(
                            user.avatar,
                            height: 30,
                            fit: BoxFit.contain,
                          ),
                          Column(
                            children: [
                              Row(
                                children: [
                                  Text(
                                    user.username,
                                    style: GoogleFonts.poppins(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15,
                                    ),
                                  ),
                                  Text(
                                    "Total xp: ${rankingList[index].xp}",
                                    style: GoogleFonts.poppins(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 10,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      );
                    }),
                  ],
                );
              },
            );
          },
        ),
      ),
    );
  }
}
