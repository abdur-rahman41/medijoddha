import 'package:flutter/material.dart';
import 'package:medijoddha/view_models/board_question/board_question_view_model.dart';
import 'package:medijoddha/views/board_question/widgets/exam/exam_card.dart';
import 'package:provider/provider.dart';

class ExamBody extends StatelessWidget {
  const ExamBody({super.key});

  @override
  Widget build(BuildContext context) {
    final questionViewModel = Provider.of<BoardQuestionViewModel>(context,listen: false);
    return Expanded(
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: questionViewModel.questions.first.data!.length,
        padding: EdgeInsets.zero,
        itemBuilder: (context, index) {
          return ExamCard(index: index);
        },
      ),
    );
  }
}