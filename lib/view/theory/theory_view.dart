import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ucode/model/level_model.dart';
import 'package:ucode/providers/theory_provider.dart';
import 'package:ucode/view/exercises/exercises_view.dart';

class TheoryView extends ConsumerStatefulWidget {
  const TheoryView({super.key, required this.level, required this.language});

  final LevelModel level;
  final String language;

  @override
  ConsumerState<TheoryView> createState() => _TheoryViewState();
}

class _TheoryViewState extends ConsumerState<TheoryView> {
  final PageController _pageController = PageController();

  void _handleNavigation(int currentIndex, int totalItems, List<dynamic> lessons) {
    if (currentIndex < totalItems - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => ExercisesView(
            level: widget.level,
            language: widget.language,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theoryData = ref.watch(theoryProvider(widget.level.id));

    return Scaffold(
      backgroundColor: const Color(0xFF17283E),
      body: theoryData.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Erro ao carregar teoria: $err')),
        data: (lessons) {
          if (lessons.isEmpty) {
            return const Center(child: Text('Sem conteúdo disponível', style: TextStyle(color: Colors.white)));
          }

          return PageView.builder(
            controller: _pageController,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: lessons.length,
            itemBuilder: (context, index) {
              final lesson = lessons[index];

              return SafeArea(
                // Usamos o Stack para sobrepor a cobra ao fundo
                child: Stack(
                  children: [
                    // A cobra posicionada no canto inferior direito
                    Positioned(
                      bottom: 80, // Ajusta para não ficar atrás do botão amarelo
                      right: -10, // Um pouco para fora para dar o efeito do mockup
                      child: Image.asset(
                        'assets/images/snakeleft.png',
                        width: 150, // Ajusta o tamanho conforme necessário
                      ),
                    ),
                    
                    // O conteúdo principal (Texto e Botão)
                    Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          LinearProgressIndicator(
                            value: (index + 1) / lessons.length,
                            backgroundColor: Colors.white10,
                            color: Colors.blue,
                          ),
                          const SizedBox(height: 30),
                          Text(
                            lesson.title,
                            style: const TextStyle(
                              color: Colors.white, 
                              fontSize: 26, 
                              fontWeight: FontWeight.bold
                            ),
                          ),
                          const SizedBox(height: 20),
                          Text(
                            lesson.content,
                            style: const TextStyle(color: Colors.white70, fontSize: 18),
                          ),
                          const Spacer(),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () => _handleNavigation(index, lessons.length, lessons),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFFFFD64F),
                                padding: const EdgeInsets.symmetric(vertical: 15),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(25)
                                ),
                              ),
                              child: Text(
                                index < lessons.length - 1 ? 'Continue' : 'Start exercises',
                                style: const TextStyle(
                                  color: Color(0xFF0F172A), 
                                  fontWeight: FontWeight.bold
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}