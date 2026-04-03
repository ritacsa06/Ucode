import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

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
          child: ListView(children: [Text('hi'), Text('chat')]),
        ),
      ),
    );
  }

  /*
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/snakeBackground.png',
              fit: BoxFit.cover,
            ),
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Image.asset('assets/images/writingLogo.png', height: 30),
                      CircleAvatar(
                        radius: 17,
                        backgroundColor: Colors.orange,
                        backgroundImage: AssetImage('assets/images/avatar.png'),
                      ),
                    ],
                  ),
                  SizedBox(height: 24),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: SizedBox(
                      width: 120,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          padding: EdgeInsets.all(10),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Image.asset('assets/icon/python.png', height: 20),
                            SizedBox(width: 14),
                            Text(
                              'Python',
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
    */
}
