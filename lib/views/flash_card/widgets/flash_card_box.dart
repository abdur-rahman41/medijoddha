import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';

class FlashCardBox extends StatelessWidget {
  final String marks;
  final String negativeMark;
  final int timeSecond;
  final int testYear;
  final String testTitle;
  const FlashCardBox({super.key, required this.marks, required this.negativeMark, required this.timeSecond, required this.testYear, required this.testTitle});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    return Container(
      margin: EdgeInsets.symmetric(horizontal: width * 0.05,vertical: height * 0.01),
      padding: EdgeInsets.symmetric(horizontal: width * 0.03,vertical: height * 0.02),
      decoration: BoxDecoration(
        color: const Color.fromRGBO(238, 245, 255, 1),
        borderRadius: BorderRadius.circular(scaleFactor * 5),
        boxShadow: const [
          BoxShadow(
            color: Color.fromRGBO(57, 113, 193, 0.25),
            blurRadius: 3,
            spreadRadius: 0,
          ),
        ]
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(text: 'Marks: $marks', color: AppColor.primaryColor, fontSize: 18, fontWeight: FontWeight.w600),
          SizedBox(height: height * 0.01),
          CustomText(text: 'Negative Marks: $negativeMark', color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w600),
          SizedBox(height: height * 0.01),
          // CustomText(text: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nam dignissim ante sit amet nisi porta mollis. ', color: AppColor.boxText, fontSize: 13, fontWeight: FontWeight.w400),
          // SizedBox(height: height * 0.02),
          Center(child: CustomText(text: 'Time: $timeSecond seconds', color: AppColor.primaryColor, fontSize: 16, fontWeight: FontWeight.w600)),
          SizedBox(height: height * 0.02),
          CustomText(text: testTitle, color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w600),
          SizedBox(height: height * 0.02),
          // const Options(text: 'Sacratis', isSelected: false),
          // const Options(text: 'Aristotle', isSelected: true),
          // const Options(text: 'Pluto', isSelected: false),
          // const Options(text: 'alexender', isSelected: false),
        ],
      ),
    );
  }
}