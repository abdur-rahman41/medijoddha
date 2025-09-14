import 'package:flutter/material.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/views/doubt_clear_question/widgets/details/question.dart';
import 'package:medijoddha/views/doubt_clear_question/widgets/details/replies.dart';

class DoubtClearDetails extends StatelessWidget {
  const DoubtClearDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Column(
        children: [
          CustomTop(title: 'Question Details'),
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