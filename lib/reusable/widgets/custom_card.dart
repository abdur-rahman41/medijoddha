import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';

class CustomCard extends StatelessWidget {
  final String text;
  final String title;
  const CustomCard({super.key, required this.text, required this.title});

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
            color: const Color.fromRGBO(255, 255, 255, 1),
            borderRadius: BorderRadius.circular(scaleFactor * 8),
            boxShadow: const [
              BoxShadow(
                color: Color.fromRGBO(0, 0, 0, 0.25),
                blurRadius: 3,
                spreadRadius: 0,
              )
            ]
          ),
          child: CustomText(text: text, color: AppColor.textColor, fontSize: 12, fontWeight: FontWeight.w400),
        ),
      ],
    );
  }
}