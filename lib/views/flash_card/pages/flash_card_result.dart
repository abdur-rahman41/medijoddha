import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/button/primary_button.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/view_models/flashcard/flash_card_question_view_model.dart';
import 'package:medijoddha/views/flash_card/widgets/flash_card_box.dart';
import 'package:provider/provider.dart';

class FlashCardResult extends StatelessWidget {
  const FlashCardResult({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    final flashCardQuestionViewModel = Provider.of<FlashCardQuestionViewModel>(context,listen: false);
    return Scaffold(
      body: Column(
        children: [
          const CustomTop(title: 'Flash Card'),
          Expanded(
            child: ListView.builder(
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              itemCount: flashCardQuestionViewModel.questions.first.flashcards!.length,
              itemBuilder: (context, index) {
                final questions = flashCardQuestionViewModel.questions.first.flashcards![index];
                return FlashCardBox(
                  marks: questions.marks.toString(),
                  negativeMark:  questions.negativeMarkingPercent.toString(), 
                  timeSecond:  questions.timeSeconds!, 
                  testYear: questions.testYear!, 
                  testTitle:  questions.testTitle.toString(),
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: width * 0.05,vertical: height * 0.05),
        child: PrimaryButton(
          onPressed: (){
            GoRouter.of(context).pushNamed(RouteConstants.flashCardSuccessful);
          }, 
          title: 'Submit',
        ),
      ),
    );
  }
}