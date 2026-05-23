import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ucode/providers/avatar_selection_provider.dart';
import 'package:ucode/widgets/custom_button.dart';

class AvatarSelectionView extends ConsumerStatefulWidget {
  const AvatarSelectionView({super.key, this.selectedAvatar});

  final String? selectedAvatar;

  @override
  ConsumerState<AvatarSelectionView> createState() =>
      _AvatarSelectionViewState();
}

final Map<String, int> avatarMap = {
  'assets/icon/bear.svg': 0,
  'assets/icon/deer.svg': 1,
  'assets/icon/panda.svg': 2,
  'assets/icon/parrot.svg': 3,
  'assets/icon/serpent.svg': 4,
  'assets/icon/jaguar.svg': 5,
  'assets/icon/bird.svg': 6,
  'assets/icon/turtle.svg': 7,
};

class _AvatarSelectionViewState extends ConsumerState<AvatarSelectionView> {
  int? _selectedIndex;

  @override
  void initState() {
    super.initState();
    if (widget.selectedAvatar != null) {
      _selectedIndex = avatarMap[widget.selectedAvatar!];
    }
  }

  Future<void> _onStartLearning() async {
    if (_selectedIndex == null) return;

    final selectedAvatarPath = avatarMap.entries
        .firstWhere((entry) => entry.value == _selectedIndex)
        .key;

    try {
      await ref
          .read(avatarSelectionProvider.notifier)
          .selectAvatar(selectedAvatarPath);

      if (!mounted) return;

      if (widget.selectedAvatar == null) {
        Navigator.pushReplacementNamed(context, "/home");
      } else {
        Navigator.of(context).pop();
      }
    } catch (e) {
      if (mounted) {
        debugPrint('Erro ao guardar avatar: $e');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/lighterBackground.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  "Please select an avatar\nthat represents you!",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    decoration: TextDecoration.none,
                  ),
                ),
              ),
              SizedBox(height: 18),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _avatarItem(0, 'assets/icon/bear.svg'),
                  SizedBox(width: 40),
                  _avatarItem(1, 'assets/icon/deer.svg'),
                ],
              ),
              SizedBox(height: 28),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _avatarItem(2, 'assets/icon/panda.svg'),
                  SizedBox(width: 40),
                  _avatarItem(3, 'assets/icon/parrot.svg'),
                ],
              ),
              SizedBox(height: 28),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _avatarItem(4, 'assets/icon/serpent.svg'),
                  SizedBox(width: 40),
                  _avatarItem(5, 'assets/icon/jaguar.svg'),
                ],
              ),
              SizedBox(height: 28),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _avatarItem(6, 'assets/icon/bird.svg'),
                  SizedBox(width: 40),
                  _avatarItem(7, 'assets/icon/turtle.svg'),
                ],
              ),

              SizedBox(height: 42),
              CustomButton(
                text: widget.selectedAvatar == null
                    ? 'Start Learning'
                    : 'Change Avatar',
                width: 327,
                height: 45,
                buttonColor: _selectedIndex != null
                    ? Color.fromRGBO(255, 214, 71, 1.0)
                    : Color.fromRGBO(128, 127, 127, 1),
                textColor: _selectedIndex != null
                    ? Color.fromRGBO(50, 84, 131, 1.0)
                    : Color.fromRGBO(65, 64, 64, 1),
                onPressed: _selectedIndex != null
                    ? () => _onStartLearning()
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _avatarItem(int index, String assetPath) {
    final isSelected = _selectedIndex == index;
    return Container(
      padding: EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: isSelected ? Colors.white : Colors.transparent,
        shape: BoxShape.circle,
      ),
      width: 100,
      height: 100,
      child: GestureDetector(
        onTap: () => setState(() => _selectedIndex = index),
        child: CircleAvatar(
          backgroundColor: Colors.transparent,
          child: SvgPicture.asset(assetPath, fit: BoxFit.contain),
        ),
      ),
    );
  }
}
