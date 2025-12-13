import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/view_models/practice_exam/practice_exam_submit_view_model.dart';
import 'package:provider/provider.dart';

class PracticeExamSolveSheetTop extends StatelessWidget {
  const PracticeExamSolveSheetTop({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    final practiceExamSubmitViewModel = Provider.of<PracticeExamSubmitViewModel>(context,listen: false);
    return Container(
      padding: EdgeInsetsGeometry.only(left: width * 0.05, right: width * 0.05, top: height * 0.05, bottom: height * 0.02),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AppColor.boxText,width: width * 0.002),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Row(
              children: [
                Icon(CupertinoIcons.question_circle_fill,color: AppColor.textColor,size: scaleFactor * 25),
                SizedBox(width: width * 0.01),
                Flexible(
                  child: Column(
                    children: [
                      CustomText(text: 'Total', color: AppColor.textColor, fontSize: 12, fontWeight: FontWeight.w400),
                      SizedBox(height: height * 0.002),
                      CustomText(text: practiceExamSubmitViewModel.totalQuestion.toString(), color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w600),
                    ],
                  ),
                ),
              ],
            )
          ),
          SizedBox(width: width * 0.03),
          Expanded(
            child: Row(
              children: [
                Icon(CupertinoIcons.check_mark_circled_solid,color: Colors.green,size: scaleFactor * 25),
                SizedBox(width: width * 0.01),
                Flexible(
                  child: Column(
                    children: [
                      CustomText(text: 'Correct', color: AppColor.textColor, fontSize: 12, fontWeight: FontWeight.w400),
                      SizedBox(height: height * 0.002),
                      CustomText(text: practiceExamSubmitViewModel.rightAnswer.toString(), color: Colors.green, fontSize: 14, fontWeight: FontWeight.w600),
                    ],
                  ),
                ),
              ],
            )
          ),
          SizedBox(width: width * 0.03),
          Expanded(
            child: Row(
              children: [
                Icon(CupertinoIcons.clear_circled_solid,color: Colors.red,size: scaleFactor * 25),
                SizedBox(width: width * 0.01),
                Flexible(
                  child: Column(
                    children: [
                      CustomText(text: 'Wrong', color: AppColor.textColor, fontSize: 12, fontWeight: FontWeight.w400),
                      SizedBox(height: height * 0.002),
                      CustomText(text: practiceExamSubmitViewModel.wrongAnswer.toString(), color: Colors.red, fontSize: 14, fontWeight: FontWeight.w600),
                    ],
                  ),
                ),
              ],
            )
          ),
          SizedBox(width: width * 0.03),
          Expanded(
            child: Row(
              children: [
                Icon(Icons.dnd_forwardslash_rounded,color: Colors.blue,size: scaleFactor * 25),
                SizedBox(width: width * 0.01),
                Flexible(
                  child: Column(
                    children: [
                      CustomText(text: 'Skipped', color: AppColor.textColor, fontSize: 12, fontWeight: FontWeight.w400),
                      SizedBox(height: height * 0.002),
                      CustomText(text: (practiceExamSubmitViewModel.totalQuestion - (practiceExamSubmitViewModel.rightAnswer + practiceExamSubmitViewModel.wrongAnswer)).toString(), color: Colors.blue, fontSize: 14, fontWeight: FontWeight.w600),
                    ],
                  ),
                ),
              ],
            )
          ),
        ],
      ),
    );
  }
}