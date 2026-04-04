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

  String getLanguageIcon(String language) {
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

  @override
  Widget build(BuildContext context) {
    final currentLanguage = ref.watch(currentLanguageProvider);

    return currentLanguage.when(
      loading: () => Image.asset('assets/images/loadingPage.png'),
      error: (err, stack) => Text('Error'),
      data: (language) => Scaffold(
        extendBody: true,
        appBar: AppBar(
          backgroundColor: const Color.fromRGBO(
            24,
            59,
            110,
            1,
          ), 
          elevation: 2, 
          centerTitle: false,
          titleSpacing: 20,
          title: Image.asset(
            'assets/icon/WritingLogo.png',
            height: 30,
            fit: BoxFit.contain,
          ),
          actions: [
            Padding(
              padding: EdgeInsets.only(right: 30),
              child: CircleAvatar(
                radius: 17,
                backgroundColor: Colors.orangeAccent,
                backgroundImage: AssetImage('assets/images/avatar.png'),
              ),
            ),
          ],
        ),
        //bottomNavigationBar: NavBar(),
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/snakeBackground.png'),
              fit: BoxFit.cover, 
            ),
          ),
          child: RefreshIndicator(
            onRefresh: () async {
              debugPrint("A atualizar dados..."); 
              await Future.delayed(const Duration(seconds: 1));
              ref.refresh(currentLanguageProvider);
            },
            child: ListView(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 14, left: 20),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          padding: EdgeInsets.all(10),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Image.asset(getLanguageIcon(language), height: 20),
                              SizedBox(width: 14),
                              Text(language),
                            ],
                          ),
                        ),
                    ),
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
