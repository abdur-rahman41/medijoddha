import 'package:flutter/material.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/views/exam/widgets/mode/live/exam_details_card.dart';
import 'package:medijoddha/views/exam/widgets/mode/live/exam_filter.dart';
import 'package:medijoddha/view_models/exam/exam_view_model.dart';
import 'package:medijoddha/view_models/practice_exam/practice_exam_view_model.dart';
import 'package:medijoddha/views/practice_exam/widgets/practice_exam_card.dart';
import 'package:provider/provider.dart';

class PracticeExamBody extends StatelessWidget {
  const PracticeExamBody({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    final practiceExamViewModel = Provider.of<PracticeExamViewModel>(context,listen: false);
    return Expanded(
      child: Column(
        children: [
          Consumer<ExamViewModel>(
            builder: (context, examViewModel, child) {
              return !examViewModel.isExamMode ?
              Column(
                children: [
                  const ExamFilter(),
                  SizedBox(height: height * 0.02),
                ],
              ): const SizedBox();
            },
          ),
          Expanded(
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: practiceExamViewModel.questions.first.questions!.length,
              padding: EdgeInsets.zero,
              itemBuilder: (context, index) {
                return Consumer<ExamViewModel>(
                  builder: (context, examViewModel, child) {
                    return examViewModel.isExamMode ?
                    PracticeExamCard(index: index):
                    ExamDetailsCard(
                      id: practiceExamViewModel.questions.first.questions![index].id!,
                      subjectId: practiceExamViewModel.questions.first.questions![index].subjectId!,
                      date: DateTime.now().toString(),
                      question: practiceExamViewModel.questions.first.questions![index].question ?? '',
                      questionImage: practiceExamViewModel.questions.first.questions![index].questionImage ?? '',
                      description: practiceExamViewModel.questions.first.questions![index].des ?? 'N/A',
                      descriptionImage: practiceExamViewModel.questions.first.questions![index].desImage ?? '',                   
                      correctAnswer: practiceExamViewModel.questions.first.questions![index].answer.toString(),
                      options: [
                        practiceExamViewModel.questions.first.questions![index].option1 ?? '',
                        practiceExamViewModel.questions.first.questions![index].option2 ?? '',
                        practiceExamViewModel.questions.first.questions![index].option3 ?? '',
                        practiceExamViewModel.questions.first.questions![index].option4 ?? '',
                        practiceExamViewModel.questions.first.questions![index].option5 ?? '',
                      ],
                      optionImages: [
                        practiceExamViewModel.questions.first.questions![index].option1Image ?? '',
                        practiceExamViewModel.questions.first.questions![index].option2Image ?? '',
                        practiceExamViewModel.questions.first.questions![index].option3Image ?? '',
                        practiceExamViewModel.questions.first.questions![index].option4Image ?? '',
                        practiceExamViewModel.questions.first.questions![index].option5Image ?? '',
                      ],
                    );
                  },
                );
              },
            ),
          ),
        ],
      )
    );
  }
}