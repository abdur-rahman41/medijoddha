import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/views/exam/widgets/statics/exam_details_dialog.dart';
import 'package:medijoddha/views/exam/widgets/statics/exam_report_bottom_sheet.dart';
import 'package:medijoddha/views/exam/widgets/statics/exam_report_dialog.dart';

class ExamReportOptions extends StatelessWidget {
  final int questionId;
  const ExamReportOptions({super.key, required this.questionId});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          child: GestureDetector(
            onTap: (){
              examReportDialog(context, questionId);
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: width * 0.03,vertical: height * 0.005),
              decoration: BoxDecoration(
                color: Colors.transparent,
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(scaleFactor * 100),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomText(text: 'Report', color: AppColor.textColor, fontSize: 10, fontWeight: FontWeight.w400),
                  SizedBox(width: width * 0.02),
                  Icon(Icons.flag,color: Colors.red,size: scaleFactor * 12),
                ],
              ),
            ),
          ),
        ),
        SizedBox(width: width * 0.01),
        Flexible(
          child: GestureDetector(
            onTap: (){
              examReportBottomSheet(context);
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: width * 0.03,vertical: height * 0.005),
              decoration: BoxDecoration(
                color: Colors.transparent,
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(scaleFactor * 100),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomText(text: 'Statics', color: AppColor.textColor, fontSize: 10, fontWeight: FontWeight.w400),
                  SizedBox(width: width * 0.02),
                  Icon(Icons.trending_up,color: Colors.green,size: scaleFactor * 12),
                ],
              ),
            ),
          ),
        ),
        SizedBox(width: width * 0.01),
        Flexible(
          child: GestureDetector(
            onTap: (){
              examDetailsDialog(context);
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: width * 0.03,vertical: height * 0.005),
              decoration: BoxDecoration(
                color: Colors.transparent,
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(scaleFactor * 100),
              ),
              child: Row(
                children: [
                  CustomText(text: 'Details', color: AppColor.textColor, fontSize: 10, fontWeight: FontWeight.w400),
                  SizedBox(width: width * 0.02),
                  Icon(Icons.format_align_right_outlined,color: AppColor.primaryColor,size: scaleFactor * 12),
                ],
              ),
            ),
          ),
        ),
        SizedBox(width: width * 0.01),
        Flexible(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: width * 0.04,vertical: height * 0.005),
            decoration: BoxDecoration(
              color: Colors.transparent,
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(scaleFactor * 100),
            ),
            child: Icon(Icons.favorite_border,size: scaleFactor * 15,color: Colors.pink),
          ),
        ),
      ],
    );
  }
}