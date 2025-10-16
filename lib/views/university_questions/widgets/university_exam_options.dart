import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/view_models/university_question/university_question_view_model.dart';
import 'package:provider/provider.dart';

class UniversityExamOptions extends StatelessWidget {
  final int slNo;
  final int questionId;
  final String text;
  const UniversityExamOptions({super.key, required this.slNo, required this.questionId, required this.text});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    final universityQuestionViewModel = Provider.of<UniversityQuestionViewModel>(context,listen: false);
    return GestureDetector(
      onTap: (){
        if(!universityQuestionViewModel.answeredQuestions.containsKey(questionId)){
          universityQuestionViewModel.answer(questionId,text);
        }
      },
      child: Consumer<UniversityQuestionViewModel>(
        builder: (context, universityQuestionViewModel, child) {
          return Container(
            width: width,
            padding: EdgeInsets.symmetric(horizontal: width * 0.03,vertical: height * 0.01),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(scaleFactor * 5),
              gradient: LinearGradient(
                colors: universityQuestionViewModel.answeredQuestions.containsKey(questionId) && universityQuestionViewModel.answeredQuestions[questionId] == text ? [const Color.fromRGBO(127, 174, 244, 1),const Color.fromRGBO(72, 111, 202, 1)] : [Colors.white,Colors.white],
              ),
              // boxShadow: const [
              //   BoxShadow(
              //     color:Color.fromRGBO(0, 0, 0, 0.25),
              //     blurRadius: 5,
              //     spreadRadius: 1,
              //   )
              // ]
            ),
            child: Row(
              children: [
                CustomText(text: '$slNo.', color: universityQuestionViewModel.answeredQuestions.containsKey(questionId) && universityQuestionViewModel.answeredQuestions[questionId] == text  ? Colors.white : AppColor.boxText, fontSize: 14, fontWeight: FontWeight.w500),
                SizedBox(width: width * 0.03),
                Expanded(
                  child: CustomText(text: text, color: universityQuestionViewModel.answeredQuestions.containsKey(questionId) && universityQuestionViewModel.answeredQuestions[questionId] == text  ? Colors.white : AppColor.boxText, fontSize: 14, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}