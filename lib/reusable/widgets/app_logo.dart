import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';

class AppLogo extends StatelessWidget {
  final double fontSize;
  const AppLogo({super.key, required this.fontSize});

  @override
  Widget build(BuildContext context) {
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    return Text(
      'Mediযোদ্ধা',
      maxLines: 1,
      overflow: TextOverflow.clip,
      textAlign: TextAlign.start,
      style: GoogleFonts.hindSiliguri(
        fontSize: scaleFactor * fontSize,
        fontWeight: FontWeight.w700,
        color: AppColor.primaryColor,
      ),
    );
  }
}