import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ucode/features/level_path/providers/current_language_provider.dart';

class LevelPathView extends ConsumerStatefulWidget {
  const LevelPathView({super.key});

  @override
  ConsumerState<LevelPathView> createState() => _LevelPathViewState();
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
    final currentLanguage = ref.watch(currentLanguageProvider);

    return Scaffold(
      extendBody: true,
      //bottomNavigationBar: NavBar(),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/snakeBackground.png'),
            fit: BoxFit.cover, // cobre o ecrã todo
          ),
        ),
        child: RefreshIndicator(
          onRefresh: () async {
            debugPrint("A atualizar dados..."); // Corrigindo o avoid_print
            await Future.delayed(const Duration(seconds: 1));
            // Aqui chamarias o teu ref.refresh(provider) se usares Riverpod
          },
          child: ListView(children: [Text(currentLanguage), Text('chat')]),
        ),
      ),
    );
  }
}
