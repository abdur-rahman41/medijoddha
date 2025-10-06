import 'package:flutter/material.dart';
import 'package:medijoddha/view_models/chapter/chapter_question_view_model.dart';
import 'package:medijoddha/views/chapter/widgets/exam/chapter_exam_card.dart';
import 'package:provider/provider.dart';

class ChapterExamBody extends StatelessWidget {
  const ChapterExamBody({super.key});

  @override
  Widget build(BuildContext context) {
    final chapterQuestionViewModel = Provider.of<ChapterQuestionViewModel>(context,listen: false);
    return Expanded(
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: chapterQuestionViewModel.questions.first.questions!.length,
        padding: EdgeInsets.zero,
        itemBuilder: (context, index) {
          return ChapterExamCard(index: index);
        },
      ),
    );
  }
}