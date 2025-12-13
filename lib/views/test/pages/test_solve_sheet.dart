import 'package:flutter/material.dart';
import 'package:medijoddha/views/test/widgets/live/solve_sheet_body.dart';
import 'package:medijoddha/views/test/widgets/live/solve_sheet_top.dart';

class TestSolveSheet extends StatelessWidget {
  const TestSolveSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Column(
        children: [
          SolveSheetTop(),
          SolveSheetBody(),
        ],
      ),
    );
  }
}