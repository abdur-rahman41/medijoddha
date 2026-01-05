import 'package:flutter/material.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/views/exam/widgets/mode/live/exam_filter.dart';
import 'package:medijoddha/view_models/exam/exam_view_model.dart';
import 'package:medijoddha/view_models/university_question/university_question_view_model.dart';
import 'package:medijoddha/views/university_questions/widgets/university_exam_card.dart';
import 'package:provider/provider.dart';

class UniversityExamBody extends StatelessWidget {
  const UniversityExamBody({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    final universityQuestionViewModel = Provider.of<UniversityQuestionViewModel>(context,listen: false);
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
              itemCount: universityQuestionViewModel.questions.first.data!.length,
              padding: EdgeInsets.zero,
              itemBuilder: (context, index) {
                return Consumer<ExamViewModel>(
                  builder: (context, examViewModel, child) {
                    return examViewModel.isExamMode ?
                    UniversityExamCard(index: index): const SizedBox();
                    // ExamDetailsCard(
                    //   id: universityQuestionViewModel.questions.first.data![index].id!,
                    //   date: DateTime.now().toString(), 
                    //   question: universityQuestionViewModel.questions.first.data![index].questionText.toString(), 
                    //   image: universityQuestionViewModel.questions.first.data![index].questionImage,
                    //   options: [
                    //     universityQuestionViewModel.questions.first.data![index].option1.toString(),
                    //     universityQuestionViewModel.questions.first.data![index].option2.toString(),
                    //     universityQuestionViewModel.questions.first.data![index].option3.toString(),
                    //     universityQuestionViewModel.questions.first.data![index].option4.toString(),
                    //     universityQuestionViewModel.questions.first.data![index].option5.toString(),
                    //   ], 
                    //   description: universityQuestionViewModel.questions.first.data![index].questionDescription.toString(), 
                    //   correctAnswer: universityQuestionViewModel.questions.first.data![index].answer.toString(),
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