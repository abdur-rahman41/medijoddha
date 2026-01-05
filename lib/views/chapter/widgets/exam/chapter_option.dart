import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/views/exam/widgets/mode/live/exam_image_loader.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/view_models/chapter/chapter_question_view_model.dart';
import 'package:medijoddha/view_models/test/test_result_submit_view_model.dart';
import 'package:provider/provider.dart';

class ChapterOptions extends StatelessWidget {
  final int questionId;
  final String slNo;
  final String text;
  final String optionImage;
  final String answerOption;
  const ChapterOptions({super.key, required this.questionId, required this.slNo, required this.text, required this.answerOption, required this.optionImage});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    final chapterQuestionViewModel = Provider.of<ChapterQuestionViewModel>(context,listen: false);
    final testResultSubmitViewModel = Provider.of<TestResultSubmitViewModel>(context,listen: false);
    return GestureDetector(
      onTap: (){
        if(!chapterQuestionViewModel.answeredQuestions.containsKey(questionId)){
          chapterQuestionViewModel.answer(questionId,slNo);
          testResultSubmitViewModel.checkAnswer(questionId: questionId, slNo: slNo, correctOption: answerOption);
        }
      },
      child: Consumer<ChapterQuestionViewModel>(
        builder: (context, chapterQuestionViewModel, child) {
          return Container(
            width: width,
            padding: EdgeInsets.symmetric(horizontal: width * 0.03,vertical: height * 0.01),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(scaleFactor * 5),
              gradient: LinearGradient(
                colors: chapterQuestionViewModel.answeredQuestions.containsKey(questionId) && chapterQuestionViewModel.answeredQuestions[questionId] == slNo ? [const Color.fromRGBO(127, 174, 244, 1),const Color.fromRGBO(72, 111, 202, 1)] : [Colors.white,Colors.white],
              ),
            ),
            child: Row(
              children: [
                CustomText(text: '$slNo.', color: chapterQuestionViewModel.answeredQuestions.containsKey(questionId) && chapterQuestionViewModel.answeredQuestions[questionId] == slNo  ? Colors.white : AppColor.boxText, fontSize: 14, fontWeight: FontWeight.w500),
                SizedBox(width: width * 0.03),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      (text.isNotEmpty) ? CustomText(text: text, color: chapterQuestionViewModel.answeredQuestions.containsKey(questionId) && chapterQuestionViewModel.answeredQuestions[questionId] == slNo  ? Colors.white : AppColor.boxText, fontSize: 14, fontWeight: FontWeight.w500) : const SizedBox(),
                      SizedBox(height: (optionImage.isNotEmpty) ? height * 0.01 : 0),
                      (optionImage.isNotEmpty) ? Image.network(
                        optionImage,
                        width: width * 0.3,
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return const ExamImageLoader(heightSize: 0.1);
                        },
                      ): const SizedBox(),
                    ],
                  )
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}