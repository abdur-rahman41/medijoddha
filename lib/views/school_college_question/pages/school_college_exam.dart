import 'package:flutter/material.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/button/primary_button.dart';
import 'package:medijoddha/views/exam/widgets/mode/live/exam_warning.dart';
import 'package:medijoddha/view_models/exam/exam_view_model.dart';
import 'package:medijoddha/view_models/school_college_question/school_college_question_view_model.dart';
import 'package:medijoddha/views/school_college_question/widgets/school_college_exam_body.dart';
import 'package:medijoddha/views/school_college_question/widgets/school_college_exam_top.dart';
import 'package:provider/provider.dart';

class SchoolCollegeExam extends StatefulWidget {
  const SchoolCollegeExam({super.key});

  @override
  State<SchoolCollegeExam> createState() => _SchoolCollegeExamState();
}

class _SchoolCollegeExamState extends State<SchoolCollegeExam> {

  SchoolCollegeQuestionViewModel? schoolCollegeQuestionViewModel;
  ExamViewModel? examViewModel;

  @override
  void didChangeDependencies() {
    examViewModel = Provider.of<ExamViewModel>(context,listen: false);
    schoolCollegeQuestionViewModel = Provider.of<SchoolCollegeQuestionViewModel>(context,listen: false);
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    examViewModel!.clear();
    schoolCollegeQuestionViewModel!.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    return Scaffold(
      body: const Column(
        children: [
          SchoolCollegeExamTop(),
          SchoolCollegeQuestionBody(),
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