import 'package:flutter/material.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/views/chapter/widgets/chapter/chapter_body.dart';
import 'package:medijoddha/views/chapter/widgets/chapter/chapter_details.dart';

class Chapter extends StatelessWidget {
  const Chapter({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Column(
        children: [
          CustomTop(title: 'Chapter Wise MCQ'),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  ChapterDetails(),
                  ChapterBody(),
                ],
              ),
            )
          ),
        ],
      ),
    );
  }
}