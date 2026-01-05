import 'package:flutter/material.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/button/primary_button.dart';
import 'package:medijoddha/views/exam/widgets/mode/live/exam_warning.dart';
import 'package:medijoddha/view_models/exam/exam_view_model.dart';
import 'package:medijoddha/view_models/university_question/university_question_view_model.dart';
import 'package:medijoddha/views/university_questions/widgets/university_exam_body.dart';
import 'package:medijoddha/views/university_questions/widgets/university_exam_top.dart';
import 'package:provider/provider.dart';

class UniversityExam extends StatefulWidget {
  const UniversityExam({super.key});

  @override
  State<UniversityExam> createState() => _UniversityExamState();
}

class _UniversityExamState extends State<UniversityExam> {

  UniversityQuestionViewModel? universityQuestionViewModel;
  ExamViewModel? examViewModel;

  @override
  void didChangeDependencies() {
    examViewModel = Provider.of<ExamViewModel>(context,listen: false);
    universityQuestionViewModel = Provider.of<UniversityQuestionViewModel>(context,listen: false);
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    examViewModel!.clear();
    universityQuestionViewModel!.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    return Scaffold(
      body: const Column(
        children: [
          UniversityExamTop(),
          UniversityExamBody(),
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
              title: 'Submit',
            ),
          ): const SizedBox();
        },
      ),
    );
  }
}