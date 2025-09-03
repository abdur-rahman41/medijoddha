import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';

class CustomTop extends StatelessWidget {
  final String title;
  const CustomTop({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    return Padding(
      padding: EdgeInsets.only(top: height * 0.05,bottom: height * 0.03,left: width * 0.05,right: width * 0.05),
      child: Row(
        children: [
          GestureDetector(
            onTap: (){
              GoRouter.of(context).pop();
            },
            child: Icon(Icons.arrow_back_ios_new,size: scaleFactor * 25,color: AppColor.textColor),
          ),
          SizedBox(width: width * 0.05),
          Expanded(
            child: Center(
              child: CustomText(text: title, color: AppColor.textColor, fontSize: 18, fontWeight: FontWeight.w600,maxLine: 2,textAlign: TextAlign.center),
            )
          ),
          Icon(Icons.arrow_back_ios_new,size: scaleFactor * 30,color: Colors.transparent),
          SizedBox(width: width * 0.05),
        ],
      ),
    );
  }
}