import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ucode/providers/current_language_provider.dart';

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

    return currentLanguage.when(
      loading: () => const CircularProgressIndicator(),
      error: (err, stack) {
  // Isto imprime na consola (Caminho 1)
  debugPrint("DETALHE DO ERRO: $err"); 
  
  // Isto desenha no telemóvel (Caminho 2)
  return Scaffold(
    body: Center(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Text(
          'O erro foi: $err', 
          style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
      ),
    ),
  );
},
      data: (language) => Scaffold(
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
            child: ListView(children: [Text(language), Text('chat')]),
          ),
        ),
      ),
    );
  }
}
