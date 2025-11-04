import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';

class LiveResultCard extends StatelessWidget {
  final String correctAnswer;
  final String wrongAnswer;
  final String skipped;
  final String mark;
  const LiveResultCard({super.key, required this. correctAnswer, required this.wrongAnswer, required this.skipped, required this.mark,});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    return Container(
      margin: EdgeInsets.only(bottom: height * 0.015,left: width * 0.05,right: width * 0.05),
      padding: EdgeInsets.symmetric(horizontal: width * 0.05,vertical: height * 0.01),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(scaleFactor * 5),
        boxShadow: [
          BoxShadow(
            color: AppColor.shadowColor,
            blurRadius: 3,
            spreadRadius: 0,
          )
        ]
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const CustomText(text: 'Correct', color: Colors.green, fontSize: 14, fontWeight: FontWeight.w600),
                SizedBox(height: height * 0.01),
                CustomText(text: correctAnswer, color: Colors.green, fontSize: 14, fontWeight: FontWeight.w400),
              ],
            )
          ),
          SizedBox(width: width * 0.03),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const CustomText(text: 'Wrong', color: Colors.red, fontSize: 14, fontWeight: FontWeight.w600),
                SizedBox(height: height * 0.01),
                CustomText(text: wrongAnswer, color: Colors.red, fontSize: 14, fontWeight: FontWeight.w400),
              ],
            )
          ),
          SizedBox(width: width * 0.03),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CustomText(text: 'Skipped', color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w600),
                SizedBox(height: height * 0.01),
                CustomText(text: skipped, color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w400),
              ],
            )
          ),
          SizedBox(width: width * 0.03),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CustomText(text: 'Marks', color: AppColor.primaryColor, fontSize: 14, fontWeight: FontWeight.w600),
                SizedBox(height: height * 0.01),
                CustomText(text: mark, color: AppColor.primaryColor, fontSize: 14, fontWeight: FontWeight.w400),
              ],
            )
          ),
        ],
      ),
    );
  }
}