import 'package:flutter/material.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/views/question_and_answer/widgets/question_details_body.dart';

class QuestionDetails extends StatelessWidget {
  const QuestionDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Column(
        children: [
          CustomTop(title: 'Questions Details'),
          QuestionDetailsBody(),
        ],
      ),
    );
  }
}