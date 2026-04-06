import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: const Color.fromRGBO(24, 59, 110, 1),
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
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
