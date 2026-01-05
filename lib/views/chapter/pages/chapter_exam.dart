import 'package:flutter/material.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/button/primary_button.dart';
import 'package:medijoddha/views/exam/widgets/mode/live/exam_warning.dart';
import 'package:medijoddha/view_models/chapter/chapter_question_view_model.dart';
import 'package:medijoddha/view_models/exam/exam_view_model.dart';
import 'package:medijoddha/view_models/test/test_result_submit_view_model.dart';
import 'package:medijoddha/views/chapter/widgets/exam/chapter_exam_body.dart';
import 'package:medijoddha/views/chapter/widgets/exam/chapter_exam_top.dart';
import 'package:provider/provider.dart';

class ChapterExam extends StatefulWidget {
  const ChapterExam({super.key});

  @override
  State<ChapterExam> createState() => _ChapterExamState();
}

class _ChapterExamState extends State<ChapterExam> {

 ChapterQuestionViewModel? chapterQuestionViewModel;
 TestResultSubmitViewModel? testResultSubmitViewModel;
 ExamViewModel? examViewModel;

  @override
  void didChangeDependencies() {
    examViewModel = Provider.of<ExamViewModel>(context,listen: false);
    chapterQuestionViewModel = Provider.of<ChapterQuestionViewModel>(context,listen: false);
    testResultSubmitViewModel = Provider.of<TestResultSubmitViewModel>(context,listen: false);
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    examViewModel!.clear();
    chapterQuestionViewModel!.clear();
    testResultSubmitViewModel!.clear();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    return Scaffold(
      body: const Column(
        children: [
          ChapterExamTop(),
          ChapterExamBody(),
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