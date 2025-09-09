import 'package:flutter/material.dart';
import 'package:medijoddha/view_models/university_question/university_question_view_model.dart';
import 'package:medijoddha/views/university_questions/widgets/university_exam_card.dart';
import 'package:provider/provider.dart';

class UniversityExamBody extends StatelessWidget {
  const UniversityExamBody({super.key});

  @override
  Widget build(BuildContext context) {
    final universityQuestionViewModel = Provider.of<UniversityQuestionViewModel>(context,listen: false);
    return Expanded(
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: universityQuestionViewModel.questions.first.data!.length,
        padding: EdgeInsets.zero,
        itemBuilder: (context, index) {
          return UniversityExamCard(index: index);
        },
      ),
    );
  }
}