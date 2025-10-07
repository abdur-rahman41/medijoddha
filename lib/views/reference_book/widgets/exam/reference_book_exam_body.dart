import 'package:flutter/material.dart';
import 'package:medijoddha/view_models/reference_book/book_reference_question_view_model.dart';
import 'package:medijoddha/views/reference_book/widgets/exam/book_exam_card.dart';
import 'package:provider/provider.dart';

class ReferenceBookExamBody extends StatelessWidget {
  const ReferenceBookExamBody({super.key});

  @override
  Widget build(BuildContext context) {
    final bookReferenceQuestionViewModel = Provider.of<BookReferenceQuestionViewModel>(context,listen: false);
    return Expanded(
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: bookReferenceQuestionViewModel.questions.first.questions!.length,
        padding: EdgeInsets.zero,
        itemBuilder: (context, index) {
          return BookExamCard(index: index);
        },
      ),
    );
  }
}