import 'package:flutter/material.dart';
import 'package:medijoddha/view_models/constant/id_view_model.dart';
import 'package:medijoddha/view_models/practice_exam/practice_exam_submit_view_model.dart';
import 'package:medijoddha/views/test/widgets/practice/practice_exam_solve_sheet_card.dart';
import 'package:provider/provider.dart';

class PracticeExamSolveSheetBody extends StatelessWidget {
  const PracticeExamSolveSheetBody({super.key});

  @override
  Widget build(BuildContext context) {
    final idViewModel = Provider.of<IdViewModel>(context,listen: false);
    final practiceExamSubmitViewModel = Provider.of<PracticeExamSubmitViewModel>(context,listen: false);
    return Expanded(
      child: ListView.builder(
        shrinkWrap: true,
        padding: EdgeInsets.zero,
        itemCount: practiceExamSubmitViewModel.questions.length,
        itemBuilder: (context, index) {
          var question = practiceExamSubmitViewModel.questions[index];
          return PracticeExamSolveSheetCard(
            id: question.id!,
            subjectId: idViewModel.subjectId!,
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