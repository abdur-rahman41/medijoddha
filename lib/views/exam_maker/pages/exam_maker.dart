import 'package:flutter/material.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/views/exam_maker/widgets/exam_maker_body.dart';

class ExamMaker extends StatelessWidget {
  const ExamMaker({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Column(
        children: [
          CustomTop(title: 'Exam Maker'),
          ExamMakerBody(),
        ],
      ),
    );
  }
}