import 'package:flutter/material.dart';
import 'package:ucode/view/level_path/level_path_view.dart';
import 'package:ucode/view/profile/profile_view.dart';
import 'package:ucode/view/ranking/ranking_view.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentPageIndex = 0;

  Widget _buildNavItem(int index, String assetPath, String keyName) {
    bool isSelected = currentPageIndex == index;

    return GestureDetector(
      key: Key(keyName),
      onTap: () {
        setState(() {
          currentPageIndex = index;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        color: Colors.transparent,
        child: Center(
          child: ImageIcon(
            AssetImage(assetPath),
            size: 26,
            color: isSelected ? Colors.white : Colors.white70,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      backgroundColor: const Color(0xFF0D1117),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(left: 20, right: 20, bottom: 24),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(40),
          child: Container(
            height: 60,
            color: const Color(0xFF1A2A4A),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(0, 'assets/icon/learn.png', 'homeTab'),
                _buildNavItem(1, 'assets/icon/ranking.png', 'leaderboardTab'),
                _buildNavItem(2, 'assets/icon/profile.png', 'profileTab'),
              ],
            ),
          ),
        ),
      ),
      body: IndexedStack(
        index: currentPageIndex,
        children: const [
          Center(child: LevelPathView()),
          Center(
            child: RankingView(),
          ),
          Center(child: ProfileView()),
        ],
      ),
    );
  }
}
