import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:medijoddha/resources/responsive/screen.dart';

class CustomText extends StatelessWidget {
  final String text;
  final double fontSize;
  final FontWeight fontWeight;
  final Color color;
  final dynamic textAlign;
  final dynamic maxLine;
  final dynamic textOverflow;
  const CustomText({super.key, required this.text, required this.color, required this.fontSize, required this.fontWeight, this.textAlign, this.maxLine, this.textOverflow});

  @override
  Widget build(BuildContext context) {
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    return Text(
      text,
      maxLines: (maxLine == null) ? null : maxLine,
      overflow: (textOverflow==null) ? TextOverflow.clip : textOverflow,
      textAlign: (textAlign==null) ? TextAlign.start : textAlign,
      style: GoogleFonts.poppins(
        fontSize: scaleFactor * fontSize,
        fontWeight: fontWeight,
        color: color,
      ),
    );
  }
}