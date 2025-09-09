import 'package:flutter/material.dart';
import 'package:medijoddha/views/board_question/widgets/exam_mode/exam_mode_card.dart';

class ExamModeBody extends StatelessWidget {
  const ExamModeBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: 2,
        padding: EdgeInsets.zero,
        itemBuilder: (context, index) {
          return const ExamModeCard(title: 'Exam Mode');
        },
      ),
    );
  }
}