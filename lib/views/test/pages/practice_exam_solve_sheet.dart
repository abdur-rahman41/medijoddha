import 'package:flutter/material.dart';
import 'package:medijoddha/views/test/widgets/practice/practice_exam_solve_sheet_body.dart';
import 'package:medijoddha/views/test/widgets/practice/practice_exam_solve_sheet_top.dart';

class PracticeExamSolveSheet extends StatelessWidget {
  const PracticeExamSolveSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Column(
        children: [
          PracticeExamSolveSheetTop(),
          PracticeExamSolveSheetBody(),
        ],
      ),
    );
  }
}