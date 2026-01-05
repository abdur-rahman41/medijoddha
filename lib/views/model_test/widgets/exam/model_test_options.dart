import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/view_models/model_test/model_test_question_view_model.dart';
import 'package:medijoddha/view_models/test/test_result_submit_view_model.dart';
import 'package:provider/provider.dart';

class ModelTestOptions extends StatelessWidget {
  final String slNo;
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
          modelTestQuestionViewModel.answer(questionId,slNo);
          testResultSubmitViewModel.checkAnswer(questionId: questionId, slNo: slNo, correctOption: correctAnswer);
        }
      },
      child: Consumer<ModelTestQuestionViewModel>(
        builder: (context, modelTestQuestionViewModel, child) {
          return Container(
            width: width,
            padding: EdgeInsets.symmetric(vertical: height * 0.005,horizontal: width * 0.03),
            decoration: BoxDecoration(
              color: (modelTestQuestionViewModel.answeredQuestions.containsKey(questionId) && modelTestQuestionViewModel.answeredQuestions[questionId] == slNo) ? AppColor.optionBackground : Colors.transparent,
              borderRadius: BorderRadius.circular(scaleFactor * 7),
              border: Border.all(color: (modelTestQuestionViewModel.answeredQuestions.containsKey(questionId) && modelTestQuestionViewModel.answeredQuestions[questionId] == slNo) ? AppColor.optionBorder : Colors.transparent, width: width * 0.005)
            ),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(scaleFactor * 7),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: (modelTestQuestionViewModel.answeredQuestions.containsKey(questionId) && modelTestQuestionViewModel.answeredQuestions[questionId] == slNo) ? AppColor.optionSlBackground : AppColor.optionSlBackgroundGrey,
                  ),
                  child: CustomText(text: slNo, color: (modelTestQuestionViewModel.answeredQuestions.containsKey(questionId) && modelTestQuestionViewModel.answeredQuestions[questionId] == slNo) ? Colors.white : AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w600),
                ),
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