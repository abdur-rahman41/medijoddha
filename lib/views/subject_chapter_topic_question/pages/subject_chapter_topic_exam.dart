import 'package:flutter/material.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/button/primary_button.dart';
import 'package:medijoddha/views/exam/widgets/mode/live/exam_warning.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/view_models/subject_chapter_topic_question/subject_chapter_topic_question_view_model.dart';
import 'package:medijoddha/views/subject_chapter_topic_question/widgets/subject_chapter_topic_body.dart';
import 'package:provider/provider.dart';

class SubjectChapterTopicExam extends StatefulWidget {
  const SubjectChapterTopicExam({super.key});

  @override
  State<SubjectChapterTopicExam> createState() => _SubjectChapterTopicExamState();
}

class _SubjectChapterTopicExamState extends State<SubjectChapterTopicExam> {

  SubjectChapterTopicQuestionViewModel? subjectChapterTopicQuestionViewModel;

  @override
  void didChangeDependencies() {
    subjectChapterTopicQuestionViewModel = Provider.of<SubjectChapterTopicQuestionViewModel>(context,listen: false);
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    subjectChapterTopicQuestionViewModel!.clear();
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
          SubjectChapterTopicBody(),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: width * 0.05,vertical: height * 0.02),
        child: PrimaryButton(
          onPressed: (){
            examWarning(context);
          }, 
          title: 'Submit'
        ),
      ),
    );
  }
}