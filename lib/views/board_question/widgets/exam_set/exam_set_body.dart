import 'package:flutter/material.dart';
import 'package:medijoddha/views/board_question/widgets/exam_set/exam_set_card.dart';

class ExamSetBody extends StatelessWidget {
  const ExamSetBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: 5,
        padding: EdgeInsets.zero,
        itemBuilder: (context, index) {
          return ExamSetCard(title: 'Set ${index+1}');
        },
      ),
    );
  }
}