import 'package:flutter/material.dart';
import 'package:medijoddha/view_models/model_test/model_test_question_view_model.dart';
import 'package:medijoddha/views/model_test/widgets/exam/model_test_exam_card.dart';
import 'package:provider/provider.dart';

class ModelTestExamBody extends StatelessWidget {
  const ModelTestExamBody({super.key});

  @override
  Widget build(BuildContext context) {
    final modelTestQuestionViewModel = Provider.of<ModelTestQuestionViewModel>(context,listen: false);
    return ListView.builder(
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: modelTestQuestionViewModel.questions.first.questions!.length,
      itemBuilder: (context, index) {
        return ModelTestExamCard(index: index);
      },
    );
  }
}