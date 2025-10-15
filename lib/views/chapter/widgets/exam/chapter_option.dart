import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/view_models/chapter/chapter_question_view_model.dart';
import 'package:provider/provider.dart';

class ChapterOptions extends StatelessWidget {
  final int questionId;
  final int slNo;
  final String text;
  final String answer;
  const ChapterOptions({super.key, required this.questionId, required this.slNo, required this.text, required this.answer});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    final chapterQuestionViewModel = Provider.of<ChapterQuestionViewModel>(context,listen: false);
    return GestureDetector(
      onTap: (){
        if(!chapterQuestionViewModel.answeredQuestions.containsKey(questionId)){
          chapterQuestionViewModel.answer(questionId,text);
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
                colors: chapterQuestionViewModel.answeredQuestions.containsKey(questionId) && chapterQuestionViewModel.answeredQuestions[questionId] == text ? [const Color.fromRGBO(127, 174, 244, 1),const Color.fromRGBO(72, 111, 202, 1)] : [Colors.white,Colors.white],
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
                CustomText(text: '$slNo.', color: chapterQuestionViewModel.answeredQuestions.containsKey(questionId) && chapterQuestionViewModel.answeredQuestions[questionId] == text  ? Colors.white : AppColor.boxText, fontSize: 14, fontWeight: FontWeight.w500),
                SizedBox(width: width * 0.03),
                Expanded(
                  child: CustomText(text: text, color: chapterQuestionViewModel.answeredQuestions.containsKey(questionId) && chapterQuestionViewModel.answeredQuestions[questionId] == text  ? Colors.white : AppColor.boxText, fontSize: 14, fontWeight: FontWeight.w500)
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}