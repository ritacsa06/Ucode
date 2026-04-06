import 'package:flutter/material.dart';

void main() => runApp(const NavigationBarApp());

class NavigationBarApp extends StatelessWidget {
  const NavigationBarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.dark(),
      home: const NavigationExample(),
    );
  }
}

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
                selectedIcon: Icon(Icons.school, color: Colors.white),
                icon: Icon(Icons.school_outlined, color: Colors.white70),
                label: 'Learn',
              ),
              NavigationDestination(
                selectedIcon: Icon(Icons.leaderboard, color: Colors.white),
                icon: Icon(Icons.leaderboard_outlined, color: Colors.white70),
                label: 'Leaderboard',
              ),
              NavigationDestination(
                selectedIcon: Icon(Icons.person, color: Colors.white),
                icon: Icon(Icons.person_outline, color: Colors.white70),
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
