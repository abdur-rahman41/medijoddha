import 'package:flutter/material.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/views/question_and_answer/widgets/topic_wise_question_card.dart';
import 'package:medijoddha/views/search_topic/widgets/search_topic_bar.dart';

class SearchTopicResult extends StatelessWidget {
  const SearchTopicResult({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    return Scaffold(
      body: Column(
        children: [
          const CustomTop(title: 'Search Any Topic'),
          Padding(
            padding: EdgeInsetsGeometry.symmetric(horizontal: width * 0.05),
            child: const SearchTopicBar(),
          ),
          SizedBox(height: height * 0.02),
          Expanded(
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: 15,
              padding: EdgeInsets.zero,
              itemBuilder:  (context, index) {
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