import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';

class TransparentButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String title;
  final dynamic backgroundColor;
  const TransparentButton({super.key, required this.onPressed, required this.title, this.backgroundColor});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: width * 0.05,vertical: height * 0.01),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(scaleFactor * 8),
          boxShadow: [
            BoxShadow(
              color: AppColor.primaryColor,
              blurRadius: 3,
              spreadRadius: 0,
            )
          ]
        ),
        child: CustomText(text: title, fontSize: 16, color: AppColor.primaryColor, fontWeight: FontWeight.w600,textAlign: TextAlign.center),
      ),
    );
  }
}