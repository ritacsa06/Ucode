import 'package:flutter/material.dart';

class NavBar extends StatefulWidget {
  const NavBar({super.key});

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> {
  int currentPageIndex = 0;

  Widget _buildNavItem(int index, String assetPath) {
    bool isSelected = currentPageIndex == index;

    return GestureDetector(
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
                _buildNavItem(0, 'assets/icon/learn.png'),
                _buildNavItem(1, 'assets/icon/ranking.png'),
                _buildNavItem(2, 'assets/icon/profile.png'),
              ],
            ),
          ),
        ),
      ),
      body: IndexedStack(
        index: currentPageIndex,
        children: const [
          Center(
            child: Text('Learn', style: TextStyle(color: Colors.white)),
          ),
          Center(
            child: Text('Leaderboard', style: TextStyle(color: Colors.white)),
          ),
          Center(
            child: Text('Profile', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
