import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/button/secondary_button.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';

class ProgramCard extends StatelessWidget {
  final String courseType;
  final String courseName;
  final String details;
  const ProgramCard({super.key, required this.courseType, required this.courseName, required this.details});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    return GestureDetector(
      onTap: (){
        GoRouter.of(context).pushNamed(RouteConstants.courses);
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: width * 0.05,vertical: height * 0.01),
        padding: EdgeInsets.symmetric(horizontal: width * 0.05,vertical: height * 0.02),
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: CustomText(text: courseType, color: AppColor.primaryColor, fontSize: 16, fontWeight: FontWeight.w600)
                ),
                SizedBox(width: width * 0.03),
                SecondaryButton(
                  onPressed: (){
                
                   }, 
                   title: 'View Details',
                ),
              ],
            ),
            SizedBox(height: height * 0.01),
            CustomText(text: courseName, color: const Color.fromRGBO(205, 48, 48, 1), fontSize: 13, fontWeight: FontWeight.w600),
            SizedBox(height: height * 0.01),
            CustomText(text: details, color: AppColor.textColor, fontSize: 13, fontWeight: FontWeight.w400,maxLine: 3,textOverflow: TextOverflow.ellipsis),
          ],
        ),
      ),
    );
  }
}