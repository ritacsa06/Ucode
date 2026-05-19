import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ucode/providers/user_data_provider.dart';
import 'package:flutter_svg/svg.dart';

class CustomAppBar extends ConsumerStatefulWidget
    implements PreferredSizeWidget {
  const CustomAppBar({super.key, this.color});
  final Color? color;

  @override
  ConsumerState<CustomAppBar> createState() => _CustomAppBarState();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _CustomAppBarState extends ConsumerState<CustomAppBar> {
  @override
  Widget build(BuildContext context) {
    final user = ref.watch(userDataProvider);
    return user.when(
      data: (userData) => AppBar(
        backgroundColor: widget.color ?? const Color.fromRGBO(24, 59, 110, 1),
        elevation: 0,
        centerTitle: false,
        titleSpacing: 20,
        title: Image.asset(
          'assets/icon/WritingLogo.png',
          height: 30,
          fit: BoxFit.contain,
        ),
        actions: [
          Container(
            margin: EdgeInsets.only(right: 30),
            padding: EdgeInsets.all(4),

            width: 50,
            height: 50,
            child: GestureDetector(
              onTap: () {
                Navigator.pushReplacementNamed(
                  context,
                  '/select_avatar',
                  arguments: (avatarPath: userData.avatar),
                );
              },
              child: CircleAvatar(
                backgroundColor: Colors.transparent,
                child: SvgPicture.asset(userData.avatar, fit: BoxFit.contain),
              ),
            ),
          ),
        ],
      ),
      loading: () => AppBar(
        backgroundColor: widget.color ?? const Color.fromRGBO(24, 59, 110, 1),
        elevation: 0,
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
      error: (error, stack) => AppBar(
        backgroundColor: widget.color ?? const Color.fromRGBO(24, 59, 110, 1),
        elevation: 0,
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
    );
  }
}
