import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/view_models/model_test/model_test_question_view_model.dart';
import 'package:medijoddha/view_models/test/test_result_submit_view_model.dart';
import 'package:provider/provider.dart';

class ModelTestOptions extends StatelessWidget {
  final int slNo;
  final int questionId;
  final String text;
  final String correctAnswer;
  const ModelTestOptions({super.key, required this.slNo, required this.questionId, required this.text, required this.correctAnswer});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    final modelTestQuestionViewModel = Provider.of<ModelTestQuestionViewModel>(context,listen: false);
    final testResultSubmitViewModel = Provider.of<TestResultSubmitViewModel>(context,listen: false);
    return GestureDetector(
      onTap: (){
        if(!modelTestQuestionViewModel.answeredQuestions.containsKey(questionId)){
          modelTestQuestionViewModel.answer(questionId,text);
          testResultSubmitViewModel.checkAnswer(questionId: questionId, slNo: text, correctOption: correctAnswer);
        }
      },
      child: Consumer<ModelTestQuestionViewModel>(
        builder: (context, modelTestQuestionViewModel, child) {
          return Container(
            width: width,
            //margin: EdgeInsets.only(bottom: height * 0.02),
            padding: EdgeInsets.symmetric(horizontal: width * 0.03,vertical: height * 0.01),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(scaleFactor * 5),
              gradient: LinearGradient(
                colors: modelTestQuestionViewModel.answeredQuestions.containsKey(questionId) && modelTestQuestionViewModel.answeredQuestions[questionId] == text ? [const Color.fromRGBO(127, 174, 244, 1),const Color.fromRGBO(72, 111, 202, 1)] : [Colors.white,Colors.white],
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
                CustomText(text: '$slNo.', color: modelTestQuestionViewModel.answeredQuestions.containsKey(questionId) && modelTestQuestionViewModel.answeredQuestions[questionId] == text  ? Colors.white : AppColor.boxText, fontSize: 14, fontWeight: FontWeight.w500),
                SizedBox(width: width * 0.03),
                Expanded(
                  child: CustomText(text: text, color: modelTestQuestionViewModel.answeredQuestions.containsKey(questionId) && modelTestQuestionViewModel.answeredQuestions[questionId] == text  ? Colors.white : AppColor.boxText, fontSize: 14, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}