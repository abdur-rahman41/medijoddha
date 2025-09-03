import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';

class DummyTextField extends StatelessWidget {
  final String title;
  final String value;
  const DummyTextField({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(text: title, color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w500),
        SizedBox(height: height * 0.01),
        Container(
          width: width,
          padding: EdgeInsets.symmetric(horizontal: width * 0.03,vertical: height * 0.02),
          decoration: BoxDecoration(
            color: AppColor.box,
            borderRadius: BorderRadius.circular(scaleFactor * 8),
            border: Border.all(color: const Color.fromRGBO(166, 195, 237, 1)),
          ),
          child: Text(value,
            style: GoogleFonts.poppins(
              fontSize: scaleFactor * 14,
              fontWeight: FontWeight.w400,
              color: AppColor.boxText,
            ),
          ),
        ),
      ],
    );
  }
}