import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';

class Options extends StatelessWidget {
  final String text;
  final bool isSelected;
  const Options({super.key, required this.text, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    return Container(
      width: width,
      margin: EdgeInsets.only(bottom: height * 0.02),
      padding: EdgeInsets.symmetric(horizontal: width * 0.05,vertical: height * 0.015),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(scaleFactor * 5),
        gradient: LinearGradient(
          colors: isSelected ? [const Color.fromRGBO(127, 174, 244, 1),const Color.fromRGBO(72, 111, 202, 1)] : [Colors.white,Colors.white],
        ),
        boxShadow: const [
          BoxShadow(
            color:Color.fromRGBO(0, 0, 0, 0.25),
            blurRadius: 5,
            spreadRadius: 1,
          )
        ]
      ),
      child: CustomText(text: text, color: isSelected ? Colors.white : AppColor.boxText, fontSize: 14, fontWeight: FontWeight.w500),
    );
  }
}