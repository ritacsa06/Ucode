import 'package:flutter/material.dart';

class NavigationExample extends StatefulWidget {
  const NavigationExample({super.key});

  @override
  State<NavigationExample> createState() => _NavigationExampleState();
}

class _NavigationExampleState extends State<NavigationExample> {
  int currentPageIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D1117),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(left: 20, right: 20, bottom: 24),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(40),
          child: NavigationBar(
            onDestinationSelected: (int index) {
              setState(() {
                currentPageIndex = index;
              });
            },
            backgroundColor: const Color(0xFF1A2A4A),
            indicatorColor: Colors.white12,
            selectedIndex: currentPageIndex,
            destinations: const <Widget>[
              NavigationDestination(
                icon: ImageIcon(
                  AssetImage('assets/icon/learn.png'),
                  color: Colors.white70,
                  size: 28,
                ),
                selectedIcon: ImageIcon(
                  AssetImage('assets/icon/learn.png'),
                  color: Colors.white,
                  size: 28,
                ),
                label: 'Learn',
              ),
              NavigationDestination(
                icon: ImageIcon(
                  AssetImage('assets/icon/ranking.png'),
                  color: Colors.white70,
                  size: 28,
                ),
                selectedIcon: ImageIcon(
                  AssetImage('assets/icon/ranking.png'),
                  color: Colors.white,
                  size: 28,
                ),
                label: 'Leaderboard',
              ),
              NavigationDestination(
                icon: ImageIcon(
                  AssetImage('assets/icon/profile.png'),
                  color: Colors.white70,
                  size: 28,
                ),
                selectedIcon: ImageIcon(
                  AssetImage('assets/icon/profile.png'),
                  color: Colors.white,
                  size: 28,
                ),
                label: 'Profile',
              ),
            ],
          ),
        ),
      ),
      body: <Widget>[
        const Center(child: Text('Learn')),
        const Center(child: Text('Leaderboard')),
        const Center(child: Text('Profile')),
      ][currentPageIndex],
    );
  }
}
