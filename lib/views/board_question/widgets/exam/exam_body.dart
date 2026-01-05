import 'package:flutter/material.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/views/exam/widgets/mode/live/exam_filter.dart';
import 'package:medijoddha/view_models/board_question/board_question_view_model.dart';
import 'package:medijoddha/view_models/exam/exam_view_model.dart';
import 'package:medijoddha/views/board_question/widgets/exam/exam_card.dart';
import 'package:provider/provider.dart';

class ExamBody extends StatelessWidget {
  const ExamBody({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    final questionViewModel = Provider.of<BoardQuestionViewModel>(context,listen: false);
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
              itemCount: questionViewModel.questions.first.data!.length,
              padding: EdgeInsets.zero,
              itemBuilder: (context, index) {
                return Consumer<ExamViewModel>(
                  builder: (context, examViewModel, child) {
                    return examViewModel.isExamMode ?
                    ExamCard(index: index): const SizedBox();
                    // ExamDetailsCard(
                    //   id: questionViewModel.questions.first.data![index].id!,
                    //   date: DateTime.now().toString(),
                    //   question: questionViewModel.questions.first.data![index].questionText.toString(), 
                    //   image: questionViewModel.questions.first.data![index].questionImage,
                    //   options: [
                    //     questionViewModel.questions.first.data![index].option1.toString(),
                    //     questionViewModel.questions.first.data![index].option2.toString(),
                    //     questionViewModel.questions.first.data![index].option3.toString(),
                    //     questionViewModel.questions.first.data![index].option4.toString(),
                    //     questionViewModel.questions.first.data![index].option5.toString(),
                    //   ], 
                    //   description: questionViewModel.questions.first.data![index].questionDescription.toString(), 
                    //   correctAnswer: questionViewModel.questions.first.data![index].answer.toString(),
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