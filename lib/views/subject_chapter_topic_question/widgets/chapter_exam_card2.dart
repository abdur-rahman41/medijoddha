import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/view_models/subject_chapter_topic_question/subject_chapter_topic_question_view_model.dart';
import 'package:medijoddha/views/subject_chapter_topic_question/widgets/chapter_options2.dart';
import 'package:provider/provider.dart';

class ChapterExamCard2 extends StatelessWidget {
  final int index;
  const ChapterExamCard2({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    final subjectChapterTopicQuestionViewModel = Provider.of<SubjectChapterTopicQuestionViewModel>(context,listen: false);
    var question = subjectChapterTopicQuestionViewModel.questions.first.questions![index];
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
                child: CustomText(text: 'Question: ${index+1}/${subjectChapterTopicQuestionViewModel.questions.first.questions!.length}', color: AppColor.primaryColor, fontSize: 12, fontWeight: FontWeight.w500),
              ),
              SizedBox(width: width * 0.05),
              const CustomText(text: 'More', color: Color.fromRGBO(187, 22, 22, 1), fontSize: 12, fontWeight: FontWeight.w600)
            ],
          ),
          SizedBox(height: height * 0.02),
          CustomText(text: question.question.toString(), color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w600),
          SizedBox(height: height * 0.02),
          (question.image != null)?
          Column(
            children: [
              Image.network(question.image,width: width),
              SizedBox(height: height * 0.02),
            ],
          ): const SizedBox(),
          ChapterOptions2(questionId: question.id!, text: question.option1),
          ChapterOptions2(questionId: question.id!, text: question.option2),
          ChapterOptions2(questionId: question.id!, text: question.option3),
          ChapterOptions2(questionId: question.id!, text: question.option4),
        ],
      ),
    );
  }
}