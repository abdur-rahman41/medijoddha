import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/view_models/subject_chapter_topic_question/subject_chapter_topic_question_view_model.dart';
import 'package:medijoddha/view_models/topics/topics_view_model.dart';
import 'package:provider/provider.dart';

class ChapterCard extends StatelessWidget {
  final int chapterId;
  final String title;
  final String description;
  const ChapterCard({super.key, required this.chapterId, required this.title, required this.description});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    final topicsViewModel = Provider.of<TopicsViewModel>(context,listen: false);
    final subjectChapterTopicQuestionViewModel = Provider.of<SubjectChapterTopicQuestionViewModel>(context,listen: false);
    return GestureDetector(
      onTap: (){
        topicsViewModel.chapterId = chapterId;
        topicsViewModel.chapterName = title;
        subjectChapterTopicQuestionViewModel.chapterId = chapterId;
        GoRouter.of(context).pushNamed(RouteConstants.topics);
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(text: title, color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w600),
                  CustomText(text: description, color: AppColor.textColor, fontSize: 12, fontWeight: FontWeight.w400),
                ],
              ),
            ),
            SizedBox(width: width * 0.05),
            Icon(Icons.arrow_forward_ios_rounded,size: scaleFactor * 20,color: AppColor.boxText),
          ],
        ),
      ),
    );
  }
}