import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';

class ResultCard extends StatelessWidget {
  final String exmineeAvatar;
  final String exmineeName;
  final String position;
  final String mark;
  const ResultCard({super.key, required this.exmineeAvatar, required this.exmineeName, required this.position, required this.mark});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    return Container(
      margin: EdgeInsets.only(bottom: height * 0.015,left: width * 0.05,right: width * 0.05),
      padding: EdgeInsets.symmetric(horizontal: width * 0.05,vertical: height * 0.02),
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
          CircleAvatar(
            radius: scaleFactor * 20,
            backgroundColor: Colors.grey.shade200,
            backgroundImage: AssetImage(exmineeAvatar),
          ),
          SizedBox(width: width * 0.05),
          Expanded(
            child: Center(child: CustomText(text: exmineeName, color: AppColor.textColor, fontSize: 12, fontWeight: FontWeight.w600,maxLine: 1)),
          ),
          SizedBox(width: width * 0.05),
          Expanded(
            child: Center(child: CustomText(text: position, color: AppColor.textColor, fontSize: 12, fontWeight: FontWeight.w600)),
          ),
          SizedBox(width: width * 0.05),
          CustomText(text: 'Mark: $mark/50', color: AppColor.textColor, fontSize: 12, fontWeight: FontWeight.w600),
        ],
      ),
    );
  }
}
