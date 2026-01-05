import 'package:flutter/material.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/views/exam/widgets/mode/live/exam_filter.dart';
import 'package:medijoddha/view_models/board_question/chapter_wise_board_question_view_model.dart';
import 'package:medijoddha/view_models/exam/exam_view_model.dart';
import 'package:medijoddha/views/board_question/widgets/chapter_wise_exam/chapter_wise_board_exam_card.dart';
import 'package:provider/provider.dart';

class ChapterWiseBoardExamBody extends StatelessWidget {
  const ChapterWiseBoardExamBody({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    final chapterWiseBoardQuestionViewModel = Provider.of<ChapterWiseBoardQuestionViewModel>(context,listen: false);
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
              itemCount: chapterWiseBoardQuestionViewModel.questions.first.data!.length,
              padding: EdgeInsets.zero,
              itemBuilder: (context, index) {
                return Consumer<ExamViewModel>(
                  builder: (context, examViewModel, child) {
                    return examViewModel.isExamMode ?
                    ChapterWiseBoardExamCard(index: index): const SizedBox();
                    // ExamDetailsCard(
                    //   id: chapterWiseBoardQuestionViewModel.questions.first.data![index].id!,
                    //   date: DateTime.now().toString(),
                    //   question: chapterWiseBoardQuestionViewModel.questions.first.data![index].questionText.toString(), 
                    //   image: chapterWiseBoardQuestionViewModel.questions.first.data![index].questionImage,
                    //   options: [
                    //     chapterWiseBoardQuestionViewModel.questions.first.data![index].option1.toString(),
                    //     chapterWiseBoardQuestionViewModel.questions.first.data![index].option2.toString(),
                    //     chapterWiseBoardQuestionViewModel.questions.first.data![index].option3.toString(),
                    //     chapterWiseBoardQuestionViewModel.questions.first.data![index].option4.toString(),
                    //     chapterWiseBoardQuestionViewModel.questions.first.data![index].option5.toString(),
                    //   ], 
                    //   description: chapterWiseBoardQuestionViewModel.questions.first.data![index].questionDescription.toString(), 
                    //   correctAnswer: chapterWiseBoardQuestionViewModel.questions.first.data![index].answer.toString(),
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