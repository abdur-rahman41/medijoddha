import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/view_models/subject_chapter_topic_question/subject_chapter_topic_question_view_model.dart';
import 'package:provider/provider.dart';

class ChapterOptions2 extends StatelessWidget {
  final int questionId;
  final String text;
  const ChapterOptions2({super.key, required this.questionId, required this.text});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    final subjectChapterTopicQuestionViewModel = Provider.of<SubjectChapterTopicQuestionViewModel>(context,listen: false);
    return GestureDetector(
      onTap: (){
        if(!subjectChapterTopicQuestionViewModel.answeredQuestions.containsKey(questionId)){
          subjectChapterTopicQuestionViewModel.answer(questionId,text);
        }
      },
      child: Consumer<SubjectChapterTopicQuestionViewModel>(
        builder: (context, subjectChapterTopicQuestionViewModel, child) {
          return Container(
            width: width,
            margin: EdgeInsets.only(bottom: height * 0.02),
            padding: EdgeInsets.symmetric(horizontal: width * 0.05,vertical: height * 0.015),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(scaleFactor * 5),
              gradient: LinearGradient(
                colors: subjectChapterTopicQuestionViewModel.answeredQuestions.containsKey(questionId) && subjectChapterTopicQuestionViewModel.answeredQuestions[questionId] == text ? [const Color.fromRGBO(127, 174, 244, 1),const Color.fromRGBO(72, 111, 202, 1)] : [Colors.white,Colors.white],
              ),
              boxShadow: const [
                BoxShadow(
                  color:Color.fromRGBO(0, 0, 0, 0.25),
                  blurRadius: 5,
                  spreadRadius: 1,
                )
              ]
            ),
            child: CustomText(text: text, color: subjectChapterTopicQuestionViewModel.answeredQuestions.containsKey(questionId) && subjectChapterTopicQuestionViewModel.answeredQuestions[questionId] == text  ? Colors.white : AppColor.boxText, fontSize: 14, fontWeight: FontWeight.w500),
          );
        },
      ),
    );
  }
}