import 'package:flutter/material.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/button/primary_button.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/view_models/chapter/chapter_question_view_model.dart';
import 'package:medijoddha/views/chapter/widgets/exam/chapter_exam_body.dart';
import 'package:provider/provider.dart';

class ChapterExam extends StatefulWidget {
  const ChapterExam({super.key});

  @override
  State<ChapterExam> createState() => _ChapterExamState();
}

class _ChapterExamState extends State<ChapterExam> {

 ChapterQuestionViewModel? chapterQuestionViewModel;

  @override
  void didChangeDependencies() {
    chapterQuestionViewModel = Provider.of<ChapterQuestionViewModel>(context,listen: false);
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    chapterQuestionViewModel!.clear();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    return Scaffold(
      body: const Column(
        children: [
          CustomTop(title: 'Chapter Wise Exam'),
          ChapterExamBody(),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: width * 0.05,vertical: height * 0.02),
        child: PrimaryButton(
          onPressed: (){
            
          }, 
          title: 'Submit'
        ),
      ),
    );
  }
}