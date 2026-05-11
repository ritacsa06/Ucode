import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ucode/widgets/custom_button.dart';

class AvatarSelectionView extends StatefulWidget {
  const AvatarSelectionView({super.key});

  @override
  State<AvatarSelectionView> createState() => _AvatarSelectionViewState();
}

class _AvatarSelectionViewState extends State<AvatarSelectionView> {
  int? _selectedIndex;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Please select an avatar that represents you!",
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 18),
        Row(
          children: [
            Container(
              padding: EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: _selectedIndex == 0 ? Colors.white : Colors.transparent,
                shape: BoxShape.circle,
              ),
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedIndex = 0;
                  });
                },
                child: CircleAvatar(
                  backgroundImage: AssetImage("assets/icon/bear.svg"),
                  backgroundColor: Colors.blue,
                  radius: 50,
                ),
              ),
            ),
            SizedBox(width: 70),
            Container(
              padding: EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: _selectedIndex == 0 ? Colors.white : Colors.transparent,
                shape: BoxShape.circle,
              ),
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedIndex = 5;
                  });
                },
                child: CircleAvatar(
                  backgroundImage: AssetImage("assets/icon/deer.svg"),
                  backgroundColor: Colors.blue,
                  radius: 50,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 39),
        Row(
          children: [
            Container(
              padding: EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: _selectedIndex == 0 ? Colors.white : Colors.transparent,
                shape: BoxShape.circle,
              ),
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedIndex = 4;
                  });
                },
                child: CircleAvatar(
                  backgroundImage: AssetImage("assets/icon/panda.svg"),
                  backgroundColor: Colors.blue,
                  radius: 50,
                ),
              ),
            ),
            SizedBox(width: 70),
            Container(
              padding: EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: _selectedIndex == 0 ? Colors.white : Colors.transparent,
                shape: BoxShape.circle,
              ),
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedIndex = 6;
                  });
                },
                child: CircleAvatar(
                  backgroundImage: AssetImage("assets/icon/parrot.svg"),
                  backgroundColor: Colors.blue,
                  radius: 50,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 39),
        Row(
          children: [
            Container(
              padding: EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: _selectedIndex == 0 ? Colors.white : Colors.transparent,
                shape: BoxShape.circle,
              ),
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedIndex = 2;
                  });
                },
                child: CircleAvatar(
                  backgroundImage: AssetImage("assets/icon/serpent.svg"),
                  backgroundColor: Colors.blue,
                  radius: 50,
                ),
              ),
            ),
            SizedBox(width: 70),
            Container(
              padding: EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: _selectedIndex == 0 ? Colors.white : Colors.transparent,
                shape: BoxShape.circle,
              ),
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedIndex = 3;
                  });
                },
                child: CircleAvatar(
                  backgroundImage: AssetImage("assets/icon/jaguar.svg"),
                  backgroundColor: Colors.blue,
                  radius: 50,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 39),
        Row(
          children: [
            Container(
              padding: EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: _selectedIndex == 0 ? Colors.white : Colors.transparent,
                shape: BoxShape.circle,
              ),
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedIndex = 7;
                  });
                },
                child: CircleAvatar(
                  backgroundImage: AssetImage("assets/icon/bird.svg"),
                  backgroundColor: Colors.blue,
                  radius: 50,
                ),
              ),
            ),
            SizedBox(width: 70),
            Container(
              padding: EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: _selectedIndex == 0 ? Colors.white : Colors.transparent,
                shape: BoxShape.circle,
              ),
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedIndex = 1;
                  });
                },
                child: CircleAvatar(
                  backgroundImage: AssetImage("assets/icon/turtle.svg"),
                  backgroundColor: Colors.blue,
                  radius: 50,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 50),
        CustomButton(
          text: 'Start Learning',
          width: 327,
          height: 45,
          buttonColor: _selectedIndex != null
              ? Color.fromRGBO(255, 214, 71, 1.0)
              : Color.fromRGBO(128, 127, 127, 1),
          textColor: _selectedIndex != null
              ? Color.fromRGBO(50, 84, 131, 1.0)
              : Color.fromRGBO(65, 64, 64, 1),
          onPressed: _selectedIndex != null
              ? () {
                  Navigator.pushNamed(context, "/home");
                }
              : null,
        ),
      ],
    );
  }
}
