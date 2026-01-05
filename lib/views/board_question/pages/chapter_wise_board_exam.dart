import 'package:flutter/material.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/button/primary_button.dart';
import 'package:medijoddha/views/exam/widgets/mode/live/exam_warning.dart';
import 'package:medijoddha/view_models/board_question/chapter_wise_board_question_view_model.dart';
import 'package:medijoddha/view_models/exam/exam_view_model.dart';
import 'package:medijoddha/views/board_question/widgets/chapter_wise_exam/chapter_wise_board_exam_body.dart';
import 'package:medijoddha/views/board_question/widgets/chapter_wise_exam/chapter_wise_exam_top.dart';
import 'package:provider/provider.dart';

class ChapterWiseBoardExam extends StatefulWidget {
  const ChapterWiseBoardExam({super.key});

  @override
  State<ChapterWiseBoardExam> createState() => _ChapterWiseBoardExamState();
}

class _ChapterWiseBoardExamState extends State<ChapterWiseBoardExam> {

  ChapterWiseBoardQuestionViewModel? chapterWiseBoardQuestionViewModel;
  ExamViewModel? examViewModel;

  @override
  void didChangeDependencies() {
    examViewModel = Provider.of<ExamViewModel>(context,listen: false);
    chapterWiseBoardQuestionViewModel = Provider.of<ChapterWiseBoardQuestionViewModel>(context,listen: false);
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    examViewModel!.clear();
    chapterWiseBoardQuestionViewModel!.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    return Scaffold(
      body: const Column(
        children: [
          ChapterWiseExamTop(),
          ChapterWiseBoardExamBody(),
        ],
      ),
      bottomNavigationBar: Consumer<ExamViewModel>(
        builder: (context, examViewModel, child) {
          return examViewModel.isExamMode ?
          Padding(
            padding: EdgeInsetsGeometry.symmetric(horizontal: width * 0.05,vertical: height * 0.02),
            child: PrimaryButton(
              onPressed: (){
                examWarning(context);
              }, 
              title: 'Submit'
            ),
          ): const SizedBox();
        },
      ),
    );
  }
}