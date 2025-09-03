import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/button/secondary_button.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';

class ArchieveQuestionCard extends StatelessWidget {
  final String date;
  final String subjectName;
  final String details;
  const ArchieveQuestionCard({super.key, required this.date, required this.subjectName, required this.details});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    return Container(
      width: width,
      margin: EdgeInsets.symmetric(horizontal: width * 0.05,vertical: height * 0.01),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(scaleFactor * 5),
        boxShadow: [
          BoxShadow(
            color: AppColor.shadowColor,
            blurRadius: 3,
            spreadRadius: 0,
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            alignment: Alignment.center,
            padding: EdgeInsets.symmetric(vertical: height * 0.02),
            decoration: BoxDecoration(
              color: Colors.white,
              gradient: const LinearGradient(colors: [Color.fromRGBO(127, 174, 244, 1),Color.fromRGBO(72, 111, 202, 1)]),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(scaleFactor * 5),
                topRight: Radius.circular(scaleFactor * 5),
              )
            ),
            child: CustomText(text: date, color: Colors.white, fontSize: 14, fontWeight: FontWeight.w500),
          ),
          SizedBox(height: height * 0.02),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.05),
            child: CustomText(text: 'Subject-$subjectName', color: AppColor.textColor, fontSize: 13, fontWeight: FontWeight.w500),
          ),
          SizedBox(height: height * 0.02),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.05),
            child: CustomText(text: details, color: AppColor.textColor, fontSize: 12, fontWeight: FontWeight.w500),
          ),
          SizedBox(height: height * 0.02),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SecondaryButton(
                onPressed: (){
              
                }, 
                title: 'Start Exam',
              ),
            ],
          ),
          SizedBox(height: height * 0.02),
        ],
      ),
    );
  }
}