import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:ucode/view/level_path/level_path_view.dart';
import 'package:ucode/view/profile/profile_view.dart';

class MainScreen extends StatefulWidget {
  final bool startLoading;
  const MainScreen({super.key, this.startLoading = true});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentPageIndex = 0;
  late bool _isLoading;

  @override
  void initState() {
    super.initState();
    _isLoading = widget.startLoading;
    if (_isLoading) _initializeApp();
  }

  Future<void> _initializeApp() async {
    // Replace with your actual loading logic
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) setState(() => _isLoading = false);
  }

  Widget _buildNavItem(int index, String assetPath, String keyName) {
    bool isSelected = currentPageIndex == index;

    return GestureDetector(
      key: Key(keyName),
      onTap: () => setState(() => currentPageIndex = index),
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

  Widget _buildShimmerNavBar() {
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20, bottom: 24),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(40),
        child: Container(
          height: 60,
          color: const Color(0xFF1A2A4A),
          child: Shimmer.fromColors(
            baseColor: const Color(0xFF1A2A4A),
            highlightColor: const Color(0xFF2E4A7A),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(3, (i) {
                return Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRealNavBar() {
    return Padding(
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
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      backgroundColor: const Color(0xFF0D1117),
      bottomNavigationBar: AnimatedSwitcher(
        duration: const Duration(milliseconds: 400),
        child: _isLoading ? _buildShimmerNavBar() : _buildRealNavBar(),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator(color: Colors.white))
          : IndexedStack(
              index: currentPageIndex,
              children: const [
                Center(child: LevelPathView()),
                Center(
                  child: Text(
                    'Leaderboard',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                Center(child: ProfileView()),
              ],
            ),
    );
  }
}
