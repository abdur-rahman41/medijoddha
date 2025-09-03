import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';

class AdmissionNoticeCard extends StatelessWidget {
  final String title;
  final String description;
  const AdmissionNoticeCard({super.key, required this.title, required this.description});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: width * 0.03,vertical: height * 0.02),
      margin: EdgeInsets.symmetric(horizontal: width * 0.05,vertical: height * 0.01),
      decoration: BoxDecoration(
        color: const Color.fromRGBO(238, 245, 255, 1),
        borderRadius: BorderRadius.circular(scaleFactor * 5)
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(text: title, color: AppColor.primaryColor, fontSize: 14, fontWeight: FontWeight.w600),
          SizedBox(height: height * 0.01),
          Row(
            children: [
              Expanded(
                child: CustomText(text: description, color: AppColor.boxText, fontSize: 13, fontWeight: FontWeight.w400),
              ),
              SizedBox(width: width * 0.03),
              Icon(Icons.keyboard_arrow_right_sharp,color: AppColor.primaryColor,size: scaleFactor * 30),
            ],
          ),
        ],
      ),
    );
  }
}