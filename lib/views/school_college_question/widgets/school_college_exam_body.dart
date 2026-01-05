import 'package:flutter/material.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/views/exam/widgets/mode/live/exam_filter.dart';
import 'package:medijoddha/view_models/exam/exam_view_model.dart';
import 'package:medijoddha/view_models/school_college_question/school_college_question_view_model.dart';
import 'package:medijoddha/views/school_college_question/widgets/school_college_exam_card.dart';
import 'package:provider/provider.dart';

class SchoolCollegeQuestionBody extends StatelessWidget {
  const SchoolCollegeQuestionBody({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    final schoolCollegeQuestionViewModel = Provider.of<SchoolCollegeQuestionViewModel>(context,listen: false);
    return Expanded(
      child: Column(
        children: [
          Consumer<ExamViewModel>(
            builder: (context, examViewModel, child) {
              return !examViewModel.isExamMode ?
              Column(
                children: [
                  const ExamFilter(),
                  SizedBox(height: height * 0.02),
                ],
              ): const SizedBox();
            },
          ),
          Expanded(
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: schoolCollegeQuestionViewModel.questions.first.data!.length,
              padding: EdgeInsets.zero,
              itemBuilder: (context, index) {
                return Consumer<ExamViewModel>(
                  builder: (context, examViewModel, child) {
                    return examViewModel.isExamMode ?
                    SchoolCollegeExamCard(index: index): const SizedBox();
                    // ExamDetailsCard(
                    //   id: schoolCollegeQuestionViewModel.questions.first.data![index].id!,
                    //   date: DateTime.now().toString(), 
                    //   question: schoolCollegeQuestionViewModel.questions.first.data![index].questionText.toString(), 
                    //   image: schoolCollegeQuestionViewModel.questions.first.data![index].questionImage,
                    //   options: [
                    //     schoolCollegeQuestionViewModel.questions.first.data![index].option1.toString(),
                    //     schoolCollegeQuestionViewModel.questions.first.data![index].option2.toString(),
                    //     schoolCollegeQuestionViewModel.questions.first.data![index].option3.toString(),
                    //     schoolCollegeQuestionViewModel.questions.first.data![index].option4.toString(),
                    //     schoolCollegeQuestionViewModel.questions.first.data![index].option5.toString(),
                    //   ], 
                    //   description: schoolCollegeQuestionViewModel.questions.first.data![index].questionDescription.toString(), 
                    //   correctAnswer: schoolCollegeQuestionViewModel.questions.first.data![index].answer.toString()
                    // );
                  },
                );
              },
            ),
          ),
        ],
      )
    );
  }
}