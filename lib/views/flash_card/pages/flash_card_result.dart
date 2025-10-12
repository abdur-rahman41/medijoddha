import 'package:flutter/material.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/button/primary_button.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/view_models/flashcard/flash_card_question_view_model.dart';
import 'package:medijoddha/view_models/test/timer_controller_view_model.dart';
import 'package:medijoddha/views/flash_card/widgets/flash_card_box.dart';
import 'package:provider/provider.dart';

class FlashCardResult extends StatefulWidget {
  const FlashCardResult({super.key});

  @override
  State<FlashCardResult> createState() => _FlashCardResultState();
}

class _FlashCardResultState extends State<FlashCardResult> {
  
  TimerControllerViewModel? timerControllerViewModel;
  FlashCardQuestionViewModel? flashCardQuestionViewModel;

  @override
  void didChangeDependencies() {
    timerControllerViewModel = Provider.of<TimerControllerViewModel>(context,listen: false);
    flashCardQuestionViewModel = Provider.of<FlashCardQuestionViewModel>(context,listen: false);
    super.didChangeDependencies();
  }


  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    return Scaffold(
      body: Column(
        children: [
          const CustomTop(title: 'Flash Card'),
          Expanded(
            child: Consumer<FlashCardQuestionViewModel>(
              builder: (context, flashCardQuestionViewModel, child) {
                return flashCardQuestionViewModel.questions.first.flashcards!.length >= flashCardQuestionViewModel.flashCardIndex+1 ?
                FlashCardBox(
                  marks: flashCardQuestionViewModel.questions.first.flashcards![flashCardQuestionViewModel.flashCardIndex].marks.toString(),
                  negativeMark:  flashCardQuestionViewModel.questions.first.flashcards![flashCardQuestionViewModel.flashCardIndex].negativeMarkingPercent.toString(), 
                  timeSecond:  flashCardQuestionViewModel.questions.first.flashcards![flashCardQuestionViewModel.flashCardIndex].timeSeconds!, 
                  testYear: flashCardQuestionViewModel.questions.first.flashcards![flashCardQuestionViewModel.flashCardIndex].testYear!, 
                  testTitle:  flashCardQuestionViewModel.questions.first.flashcards![flashCardQuestionViewModel.flashCardIndex].testTitle.toString(),
                ): 
                Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                    child: const CustomText(text: 'No more question found right now.', color: Colors.red, fontSize: 16, fontWeight: FontWeight.w600),
                  ),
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
            flashCardQuestionViewModel!.nextQuestion();
          }, 
          title: 'Next',
        ),
      ),
    );
  }
}