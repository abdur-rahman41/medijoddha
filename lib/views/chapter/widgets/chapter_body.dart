import 'package:flutter/material.dart';
import 'package:medijoddha/views/chapter/widgets/chapter_card.dart';

class ChapterBody extends StatelessWidget {
  const ChapterBody({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: 15,
      padding: EdgeInsets.zero,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        return const ChapterCard(title: 'Chapter 01: Introduction');
      },
    );
  }
}