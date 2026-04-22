import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ucode/widgets/custom_button.dart';

class LessonView extends StatelessWidget{
   const LessonView({
     super.key,
     required this.lesson,
     required this.onNext,

   });
   
   final String lesson;
   final VoidCallback onNext;
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(9, 18, 31, 1.0),
      body: Stack(
        children: [
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 60),
                  Spacer(),
                  Text(
                    lesson,
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 40),

                  const Spacer(),

                  Center(
                    child: CustomButton(
                      text: 'Submit',
                      width: 290,
                      height: 45,
                      buttonColor:
                           Color.fromRGBO(255, 214, 71, 1.0),
                      textColor:
                           Color.fromRGBO(50, 84, 131, 1.0),
                      onPressed: onNext
                            
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }




  
}