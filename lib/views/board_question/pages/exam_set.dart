import 'package:flutter/material.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/views/board_question/widgets/exam_set/exam_set_body.dart';

class ExamSet extends StatelessWidget {
  const ExamSet({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Column(
        children: [
          CustomTop(title: 'Chapter One MCQ'),
          ExamSetBody(),
        ],
      ),
    );
  }
}