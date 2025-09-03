import 'package:flutter/material.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/views/question_and_answer/widgets/topic_wise_question_card.dart';

class TopicWiseQuestion extends StatelessWidget {
  const TopicWiseQuestion({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const CustomTop(title: 'Topic Wise Question'),
          Expanded(
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: 10,
              padding: EdgeInsets.zero,
              itemBuilder: (context, index) {
                return const TopicWiseQuestionCard(
                  subjectName: 'Biology', 
                  topicName: ' Chapter One-Introduction', 
                  totalQuestion: '50',
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}