import 'package:flutter/material.dart';
import 'package:medijoddha/view_models/subject_chapter_topic_question/subject_chapter_topic_question_view_model.dart';
import 'package:medijoddha/views/subject_chapter_topic_question/widgets/chapter_exam_card2.dart';
import 'package:provider/provider.dart';

class SubjectChapterTopicBody extends StatelessWidget {
  const SubjectChapterTopicBody({super.key});

  @override
  Widget build(BuildContext context) {
    final subjectChapterTopicQuestionViewModel = Provider.of<SubjectChapterTopicQuestionViewModel>(context,listen: false);
    return Expanded(
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: subjectChapterTopicQuestionViewModel.questions.first.questions!.length,
        padding: EdgeInsets.zero,
        itemBuilder: (context, index) {
          return ChapterExamCard2(index: index);
        },
      ),
    );
  }
}