import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/model/practice_exam/practice_exam_model.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/views/exam/widgets/mode/live/exam_mode_dialog.dart';
import 'package:medijoddha/view_models/board_question/chapter_wise_board_question_view_model.dart';
import 'package:medijoddha/view_models/constant/id_view_model.dart';
import 'package:medijoddha/view_models/practice_exam/practice_exam_view_model.dart';
import 'package:medijoddha/view_models/topics/topics_view_model.dart';
import 'package:provider/provider.dart';

class ChapterCard extends StatelessWidget {
  final int chapterId;
  final int subjectId;
  final String title;
  final String description;
  final int navigateIndex;
  const ChapterCard({super.key, required this.chapterId, required this.title, required this.description, required this.subjectId, required this.navigateIndex});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    final idViewModel = Provider.of<IdViewModel>(context, listen: false);
    final practiceExamViewModel = Provider.of<PracticeExamViewModel>(context,listen: false);
    final topicsViewModel = Provider.of<TopicsViewModel>(context,listen: false);
    final chapterWiseBoardQuestionViewModel = Provider.of<ChapterWiseBoardQuestionViewModel>(context,listen: false);
    return GestureDetector(
      onTap: (){
        idViewModel.chapterId = chapterId;
        PracticeExamId practiceExamId = PracticeExamId(
          subjectId: subjectId,
          chapterId: chapterId,
          isBoard: false,
          totalQuestion: 5,
        );
        if(navigateIndex==0){
          examModeDialog(
            context, 
            () async{
              final navigator = Navigator.of(context);
              await practiceExamViewModel.fetchQuestionsOnPressed(context, practiceExamId);
              navigator.pop();
            }
          );
        }else if(navigateIndex==1){
          topicsViewModel.chapterId = chapterId;
          topicsViewModel.subjectId = subjectId;
          GoRouter.of(context).pushNamed(RouteConstants.topics);
        }else if(navigateIndex==2){
          chapterWiseBoardQuestionViewModel.chapterId = chapterId;
          chapterWiseBoardQuestionViewModel.subjectId = subjectId;
          examModeDialog(
            context, 
            () async{
              final navigator = Navigator.of(context);
              await chapterWiseBoardQuestionViewModel.fetchQuestionOnPressed(context);
              navigator.pop();
            }
          );
        }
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