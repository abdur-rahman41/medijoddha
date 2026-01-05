import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/data/free_section_data.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/view_models/chapter/chapter_view_model.dart';
import 'package:medijoddha/view_models/constant/id_view_model.dart';
import 'package:medijoddha/view_models/lecture/lecture_view_model.dart';
import 'package:medijoddha/view_models/subject_chapter_topic_question/subject_chapter_topic_question_view_model.dart';
import 'package:provider/provider.dart';

class SubjectCard extends StatelessWidget {
  final int index;
  final int subjectId;
  final String subjectImage;
  final String subjectName;
  final String subjectTitle;
  final String details;
  const SubjectCard({super.key, required this.index, required this.subjectId, required this.subjectImage, required this.subjectName, required this.subjectTitle, required this.details});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    final idViewModel = Provider.of<IdViewModel>(context, listen: false);
    final chapterViewModel = Provider.of<ChapterViewModel>(context,listen: false);
    final subjectChapterTopicQuestionViewModel = Provider.of<SubjectChapterTopicQuestionViewModel>(context,listen: false);
    final lectureViewModel = Provider.of<LectureViewModel>(context,listen: false);
    return GestureDetector(
      onTap: (){
        idViewModel.subjectId = subjectId;
        chapterViewModel.subjectId = subjectId;
        chapterViewModel.subjectName = subjectName;
        subjectChapterTopicQuestionViewModel.subjectId = subjectId;
        if(idViewModel.isLectureMode == false){
          FreeSectionData.freeSectionNavigation();
        }else{
          lectureViewModel.subjectId = subjectId;
          lectureViewModel.lectureOnPressed(context);
        }
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: width * 0.05,vertical: height * 0.01),
        padding: EdgeInsets.symmetric(horizontal: width * 0.05,vertical: height * 0.02),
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
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(text: subjectName, color: (index%2==0) ? const Color.fromRGBO(99, 138, 22, 1) : const Color.fromRGBO(3, 104, 140, 1), fontSize: 16, fontWeight: FontWeight.w600),
                  SizedBox(height: height * 0.005),
                  CustomText(text: subjectTitle, color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w700),
                  SizedBox(height: height * 0.005),
                  CustomText(text: details, color: AppColor.boxText, fontSize: 13, fontWeight: FontWeight.w400,maxLine: 3,textOverflow: TextOverflow.ellipsis),
                ],
              )
            ),
            SizedBox(width: width * 0.05),
            Container(
              width: width * 0.15,
              color: Colors.transparent,
              child: Image.network(subjectImage,width: width * 0.16),
            ),
          ],
        )
      ),
    );
  }
}