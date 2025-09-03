import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/button/secondary_button.dart';
import 'package:medijoddha/reusable/button/transparent_button.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/views/exam/widgets/exam/exam_card.dart';

class ExamBody extends StatelessWidget {
  const ExamBody({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    return Column(
      children: [
        Container(
          width: width,
          margin: EdgeInsets.symmetric(vertical: height * 0.01,horizontal: width * 0.05),
          padding: EdgeInsets.symmetric(horizontal: width * 0.05,vertical: height * 0.02),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(scaleFactor * 5),
            boxShadow: const[
              BoxShadow(
                color: Color.fromRGBO(0, 0, 0, 0.25),
                blurRadius: 5,
                spreadRadius: 0,
              ),
            ]
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: CustomText(text: 'Question: 2/50', color: AppColor.primaryColor, fontSize: 12, fontWeight: FontWeight.w500),
                  ),
                  SizedBox(width: width * 0.05),
                  const CustomText(text: 'More', color: Color.fromRGBO(187, 22, 22, 1), fontSize: 12, fontWeight: FontWeight.w600)
                ],
              ),
              SizedBox(height: height * 0.02),
              const ExamCard(),
            ],
          ),
        ),
        SizedBox(height: height * 0.02),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.05),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TransparentButton(
                onPressed: (){
          
                }, 
                title: 'Previous',
              ),
              SizedBox(width: width * 0.05),
              SecondaryButton(
                onPressed: (){
          
                }, 
                title: 'Next        ',
                fontSize: 16,
              ),
            ],
          ),
        )
      ],
    );
  }
}