import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/button/secondary_button.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';

class TopicWiseQuestionCard extends StatelessWidget {
  final String subjectName;
  final String topicName;
  final String totalQuestion;
  const TopicWiseQuestionCard({super.key, required this.subjectName, required this.topicName, required this.totalQuestion});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    return Container(
      width: width,
      padding: EdgeInsets.symmetric(horizontal: width * 0.03,vertical: height * 0.02),
      margin: EdgeInsets.symmetric(horizontal: width * 0.05,vertical: height * 0.01),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(scaleFactor * 5),
        boxShadow: const [
          BoxShadow(
            color: Color.fromRGBO(0, 0, 0, 0.25),
            blurRadius: 3,
            spreadRadius: 0,
          )
        ]
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(text: subjectName, color: const Color.fromRGBO(205, 48, 48, 1), fontSize: 15, fontWeight: FontWeight.w600),
          SizedBox(height: height * 0.01),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(text: 'Topic Name: $topicName', color: AppColor.primaryColor, fontSize: 16, fontWeight: FontWeight.w600),
                    SizedBox(height: height * 0.005),
                    CustomText(text: 'Total Questions: $totalQuestion ', color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w400),
                  ],
                ),
              ),
              SizedBox(width: width * 0.03),
              SecondaryButton(
                onPressed: (){
                  GoRouter.of(context).pushNamed(RouteConstants.questionDetails);
                }, 
                title: 'View Question',
              ),
            ],
          )
        ],
      ),
    );
  }
}