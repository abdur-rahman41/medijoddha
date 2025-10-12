import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';

class ExamOption extends StatelessWidget {
  final int slNo;
  final String option;
  final Color color;
  const ExamOption({super.key, required this.slNo, required this.option, required this.color});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    return Container(
      width: width,
      color: color,
      margin: EdgeInsets.only(bottom: height * 0.01),
      padding: EdgeInsets.symmetric(vertical: height * 0.005),
      child: Row(
        children: [
          CustomText(text: '$slNo.', color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w600),
          SizedBox(width: width * 0.03),
          Expanded(
            child: CustomText(text: option, color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}