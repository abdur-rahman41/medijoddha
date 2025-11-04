import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/view_models/chapter/chapter_view_model.dart';
import 'package:provider/provider.dart';

class SchoolCollegeDetails extends StatelessWidget {
  const SchoolCollegeDetails({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    final chapterViewModel = Provider.of<ChapterViewModel>(context,listen: false);
    return Container(
      width: width,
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
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CustomText(text: chapterViewModel.subjectName, color: AppColor.primaryColor, fontSize: 16, fontWeight: FontWeight.w600),
          // SizedBox(height: height * 0.01),
          // Row(
          //   children: [
          //     Expanded(
          //       child: CustomText(text: 'Class Nine Ten', color: AppColor.textColor, fontSize: 13, fontWeight: FontWeight.w500),
          //     ),
          //     SizedBox(width: width * 0.03),
          //     Expanded(
          //       child: Align(
          //         alignment: Alignment.centerRight,
          //         child: CustomText(text: 'Total MCQ Test-20', color: AppColor.textColor, fontSize: 13, fontWeight: FontWeight.w500),
          //       ),
          //     ),
          //   ],
          // ),
          // SizedBox(height: height * 0.005),
          // Row(
          //   children: [
          //     Expanded(
          //       child: CustomText(text: 'Total Chapters-12', color: AppColor.textColor, fontSize: 13, fontWeight: FontWeight.w500),
          //     ),
          //     SizedBox(width: width * 0.03),
          //     Expanded(
          //       child: Align(
          //         alignment: Alignment.centerRight,
          //         child: CustomText(text: 'Time : 20 min', color: AppColor.textColor, fontSize: 13, fontWeight: FontWeight.w500),
          //       ),
          //     ),
          //   ],
          // ),
        ],
      ),
    );
  }
}