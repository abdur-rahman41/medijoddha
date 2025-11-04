import 'package:flutter/material.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/exam/exam_details_card.dart';
import 'package:medijoddha/reusable/exam/exam_filter.dart';
import 'package:medijoddha/view_models/chapter/chapter_question_view_model.dart';
import 'package:medijoddha/view_models/exam/exam_view_model.dart';
import 'package:medijoddha/views/chapter/widgets/exam/chapter_exam_card.dart';
import 'package:provider/provider.dart';

class ChapterExamBody extends StatelessWidget {
  const ChapterExamBody({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    final chapterQuestionViewModel = Provider.of<ChapterQuestionViewModel>(context,listen: false);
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
              itemCount: chapterQuestionViewModel.questions.first.questions!.length,
              padding: EdgeInsets.zero,
              itemBuilder: (context, index) {
                return Consumer<ExamViewModel>(
                  builder: (context, examViewModel, child) {
                    return examViewModel.isExamMode ?
                    ChapterExamCard(index: index):
                    ExamDetailsCard(
                      id: chapterQuestionViewModel.questions.first.questions![index].id!,
                      date: DateTime.now().toString(),
                      question: chapterQuestionViewModel.questions.first.questions![index].question.toString(),
                      image: chapterQuestionViewModel.questions.first.questions![index].image,
                      description: chapterQuestionViewModel.questions.first.questions![index].des.toString(),
                      correctAnswer: chapterQuestionViewModel.questions.first.questions![index].answer.toString(),
                      options: [
                        chapterQuestionViewModel.questions.first.questions![index].option1.toString(),
                        chapterQuestionViewModel.questions.first.questions![index].option2.toString(),
                        chapterQuestionViewModel.questions.first.questions![index].option3.toString(),
                        chapterQuestionViewModel.questions.first.questions![index].option4.toString(),
                        chapterQuestionViewModel.questions.first.questions![index].option5.toString(),
                      ],
                    );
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