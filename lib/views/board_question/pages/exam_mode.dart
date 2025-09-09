import 'package:flutter/material.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/views/board_question/widgets/exam_mode/exam_mode_body.dart';

class ExamMode extends StatelessWidget {
  const ExamMode({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Column(
        children: [
          CustomTop(title: 'Exam Mode'),
          ExamModeBody(),
        ],
      ),
    );
  }
}