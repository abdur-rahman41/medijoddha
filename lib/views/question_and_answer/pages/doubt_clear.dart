import 'package:flutter/material.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/views/question_and_answer/widgets/question.dart';
import 'package:medijoddha/views/question_and_answer/widgets/replies.dart';

class DoubtClear extends StatelessWidget {
  const DoubtClear({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Column(
        children: [
          CustomTop(title: 'Doubt Clear'),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Question(),
                  Replies(),
                ],
              ),
            )
          ),
        ],
      ),
    );
  }
}