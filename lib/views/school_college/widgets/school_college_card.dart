import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/views/exam/widgets/mode/live/exam_mode_dialog.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/view_models/school_college_question/school_college_question_view_model.dart';
import 'package:provider/provider.dart';

class SchoolCollegeCard extends StatelessWidget {
  final int schoolCollegeId;
  final String schoolCollegeName;
  const SchoolCollegeCard({super.key, required this.schoolCollegeId, required this.schoolCollegeName,});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    final schoolCollegeQuestionViewModel = Provider.of<SchoolCollegeQuestionViewModel>(context,listen: false);
    return GestureDetector(
      onTap: (){
        examModeDialog(
          context, 
          () async{
            final navigator = Navigator.of(context);
            await schoolCollegeQuestionViewModel.fetchQuestionOnPressed(context, schoolCollegeId);
            navigator.pop();
          },
        );
      },
      child: Container(
        margin: EdgeInsets.symmetric(vertical: height * 0.01,horizontal: width * 0.05),
        padding: EdgeInsets.symmetric(horizontal: width * 0.05,vertical: height * 0.015),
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
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: CustomText(text: schoolCollegeName, color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w600),
            ),
            SizedBox(width: width * 0.05),
            Icon(Icons.arrow_forward_ios_rounded,size: scaleFactor * 20,color: AppColor.boxText),
          ],
        ),
      ),
    );
  }
}