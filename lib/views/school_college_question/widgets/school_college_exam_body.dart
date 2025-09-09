import 'package:flutter/material.dart';
import 'package:medijoddha/view_models/school_college_question/school_college_question_view_model.dart';
import 'package:medijoddha/views/school_college_question/widgets/school_college_exam_card.dart';
import 'package:provider/provider.dart';

class SchoolCollegeQuestionBody extends StatelessWidget {
  const SchoolCollegeQuestionBody({super.key});

  @override
  Widget build(BuildContext context) {
    final schoolCollegeQuestionViewModel = Provider.of<SchoolCollegeQuestionViewModel>(context,listen: false);
    return Expanded(
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: schoolCollegeQuestionViewModel.questions.first.data!.length,
        padding: EdgeInsets.zero,
        itemBuilder: (context, index) {
          return SchoolCollegeExamCard(index: index);
        },
      ),
    );
  }
}