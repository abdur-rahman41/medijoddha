import 'package:flutter/material.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/views/exam/widgets/mode/live/exam_filter.dart';
import 'package:medijoddha/view_models/exam/exam_view_model.dart';
import 'package:medijoddha/view_models/reference_book/book_reference_question_view_model.dart';
import 'package:medijoddha/views/reference_book/widgets/exam/book_exam_card.dart';
import 'package:provider/provider.dart';

class ReferenceBookExamBody extends StatelessWidget {
  const ReferenceBookExamBody({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    final bookReferenceQuestionViewModel = Provider.of<BookReferenceQuestionViewModel>(context,listen: false);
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
              itemCount: bookReferenceQuestionViewModel.questions.first.questions!.length,
              padding: EdgeInsets.zero,
              itemBuilder: (context, index) {
                return Consumer<ExamViewModel>(
                  builder: (context, examViewModel, child) {
                    return examViewModel.isExamMode ?
                    BookExamCard(index: index): const SizedBox();
                    // ExamDetailsCard(
                    //   id: bookReferenceQuestionViewModel.questions.first.questions![index].id!,
                    //   date: bookReferenceQuestionViewModel.questions.first.questions![index].createdAt.toString(), 
                    //   question: bookReferenceQuestionViewModel.questions.first.questions![index].question.toString(), 
                    //   image: bookReferenceQuestionViewModel.questions.first.questions![index].image,
                    //   options: [
                    //     bookReferenceQuestionViewModel.questions.first.questions![index].option1.toString(),
                    //     bookReferenceQuestionViewModel.questions.first.questions![index].option2.toString(),
                    //     bookReferenceQuestionViewModel.questions.first.questions![index].option3.toString(),
                    //     bookReferenceQuestionViewModel.questions.first.questions![index].option4.toString(),
                    //     bookReferenceQuestionViewModel.questions.first.questions![index].option5.toString(),
                    //   ], 
                    //   description: bookReferenceQuestionViewModel.questions.first.questions![index].des.toString(), 
                    //   correctAnswer: bookReferenceQuestionViewModel.questions.first.questions![index].answer.toString(),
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