import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/view_models/school_college_question/school_college_question_view_model.dart';
import 'package:medijoddha/views/school_college_question/widgets/school_college_options.dart';
import 'package:provider/provider.dart';

class SchoolCollegeExamCard extends StatelessWidget {
  final int index;
  const SchoolCollegeExamCard({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    final schoolCollegeQuestionViewModel = Provider.of<SchoolCollegeQuestionViewModel>(context,listen: false);
    var question = schoolCollegeQuestionViewModel.questions.first.data![index];
    return Container(
      width: width,
      margin: EdgeInsets.symmetric(vertical: height * 0.02,horizontal: width * 0.05),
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
                child: CustomText(text: 'Question: ${index+1}/${schoolCollegeQuestionViewModel.questions.first.data!.length}', color: AppColor.primaryColor, fontSize: 12, fontWeight: FontWeight.w500),
              ),
              SizedBox(width: width * 0.05),
              CustomText(text: 'MediJoddha', color: AppColor.primaryColor, fontSize: 12, fontWeight: FontWeight.w600)
            ],
          ),
          SizedBox(height: height * 0.02),
          CustomText(text: question.questionText.toString(), color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w600),
          SizedBox(height: height * 0.02),
          (question.questionImage != null)?
          Column(
            children: [
              Image.network(question.questionImage,width: width),
              SizedBox(height: height * 0.02),
            ],
          ): const SizedBox(),
          SchoolCollegeOptions(slNo: 1,questionId: question.questionId!, text: question.option1),
          SchoolCollegeOptions(slNo: 2,questionId: question.questionId!, text: question.option2),
          SchoolCollegeOptions(slNo: 3,questionId: question.questionId!, text: question.option3),
          SchoolCollegeOptions(slNo: 4,questionId: question.questionId!, text: question.option4),
          SchoolCollegeOptions(slNo: 5,questionId: question.questionId!, text: question.option5),
        ],
      ),
    );
  }
}