import 'package:flutter/material.dart';
import 'package:medijoddha/view_models/test/test_result_submit_view_model.dart';
import 'package:medijoddha/views/test/widgets/live/solve_sheet_card.dart';
import 'package:provider/provider.dart';

class SolveSheetBody extends StatelessWidget {
  const SolveSheetBody({super.key});

  @override
  Widget build(BuildContext context) {
    final testResultSubmitViewModel = Provider.of<TestResultSubmitViewModel>(context,listen: false);
    return Expanded(
      child: ListView.builder(
        shrinkWrap: true,
        padding: EdgeInsets.zero,
        itemCount: testResultSubmitViewModel.questions.length,
        itemBuilder: (context, index) {
          var question = testResultSubmitViewModel.questions[index];
          return SolveSheetCard(
            id: question.id!,
            date: DateTime.now().toString(),
            question: question.question ?? '',
            questionImage: question.questionImage ?? '',
            description: question.des ?? 'N/A',
            descriptionImage: question.desImage ?? '',                   
            correctAnswer: question.answer.toString(),
            options: [
              question.option1 ?? '',
              question.option2 ?? '',
              question.option3 ?? '',
              question.option4 ?? '',
              question.option5 ?? '',
            ],
            optionImages: [
              question.option1Image ?? '',
              question.option2Image ?? '',
              question.option3Image ?? '',
              question.option4Image ?? '',
              question.option5Image ?? '',
            ],
          );
        },
      ),
    );
  }
}