import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';

class SectionCard extends StatelessWidget {
  final String imageUrl;
  final String title;
  const SectionCard({super.key, required this.imageUrl, required this.title});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    return Container(
      margin: EdgeInsets.symmetric(vertical: height * 0.01),
      padding: EdgeInsets.symmetric(horizontal: width * 0.05,vertical: height * 0.01),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(scaleFactor * 5),
        boxShadow: const[
          BoxShadow(
            color: Color.fromRGBO(0, 0, 0, 0.25),
            blurRadius: 5,
            spreadRadius: 0,
          )
        ]
      ),
      child: Row(
        children: [
          Container(
            width: width * 0.07,
            color: Colors.transparent,
            child: Image.asset(imageUrl,width: width * 0.07),
          ),
          SizedBox(width: width * 0.05),
          Expanded(
            child: CustomText(text: title, color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w500),
          ),
          SizedBox(width: width * 0.05),
          Icon(Icons.arrow_forward_ios_rounded,size: scaleFactor * 20,color: AppColor.boxText),
        ],
      ),
    );
  }
}