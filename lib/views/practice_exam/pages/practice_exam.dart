import 'package:flutter/material.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/button/primary_button.dart';
import 'package:medijoddha/views/exam/widgets/mode/practice/practice_exam_report.dart';
import 'package:medijoddha/view_models/exam/exam_view_model.dart';
import 'package:medijoddha/view_models/practice_exam/practice_exam_submit_view_model.dart';
import 'package:medijoddha/view_models/practice_exam/practice_exam_view_model.dart';
import 'package:medijoddha/views/practice_exam/widgets/practice_exam_body.dart';
import 'package:medijoddha/views/practice_exam/widgets/practice_exam_top.dart';
import 'package:provider/provider.dart';

class PracticeExam extends StatefulWidget {
  const PracticeExam({super.key});

  @override
  State<PracticeExam> createState() => _PracticeExamState();
}

class _PracticeExamState extends State<PracticeExam> {

 PracticeExamViewModel? practiceExamViewModel;
 PracticeExamSubmitViewModel? practiceExamSubmitViewModel;
 ExamViewModel? examViewModel;

  @override
  void didChangeDependencies() {
    examViewModel = Provider.of<ExamViewModel>(context,listen: false);
    practiceExamViewModel = Provider.of<PracticeExamViewModel>(context,listen: false);
    practiceExamSubmitViewModel = Provider.of<PracticeExamSubmitViewModel>(context,listen: false);
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    examViewModel!.clear();
    practiceExamViewModel!.clear();
    practiceExamSubmitViewModel!.clear();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    return Scaffold(
      body: const Column(
        children: [
          PracticeExamTop(),
          PracticeExamBody(),
        ],
      ),
      bottomNavigationBar: Consumer<ExamViewModel>(
        builder: (context, examViewModel, child) {
          return examViewModel.isExamMode ?
          Padding(
            padding: EdgeInsetsGeometry.symmetric(horizontal: width * 0.05,vertical: height * 0.02),
            child: PrimaryButton(
              onPressed: (){
                practiceExamReport(context);
              }, 
              title: 'Submit'
            ),
          ): const SizedBox();
        },
      ),
    );
  }
}