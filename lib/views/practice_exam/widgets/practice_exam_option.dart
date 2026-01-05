import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/views/exam/widgets/mode/live/exam_image_loader.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/view_models/practice_exam/practice_exam_submit_view_model.dart';
import 'package:medijoddha/view_models/practice_exam/practice_exam_view_model.dart';
import 'package:provider/provider.dart';

class PracticeExamOption extends StatelessWidget {
  final int questionId;
  final String slNo;
  final String text;
  final String optionImage;
  final String answerOption;
  const PracticeExamOption({super.key, required this.questionId, required this.slNo, required this.text, required this.answerOption, required this.optionImage});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    final practiceExamViewModel = Provider.of<PracticeExamViewModel>(context,listen: false);
    final practiceExamSubmitViewModel = Provider.of<PracticeExamSubmitViewModel>(context,listen: false);
    return GestureDetector(
      onTap: (){
        if(!practiceExamViewModel.answeredQuestions.containsKey(questionId)){
          practiceExamViewModel.answer(questionId:questionId, userAnswer: slNo);
          practiceExamSubmitViewModel.checkAnswer(questionId: questionId, userAnswer: slNo, correctOption: answerOption);
        }
      },
      child: Consumer<PracticeExamViewModel>(
        builder: (context, practiceExamViewModel, child) {
          return Container(
            width: width,
            padding: EdgeInsets.symmetric(horizontal: width * 0.03,vertical: height * 0.01),
            decoration: BoxDecoration(
              color: (practiceExamViewModel.answeredQuestions.containsKey(questionId) && practiceExamViewModel.answeredQuestions[questionId] == slNo) ? AppColor.optionBackground : Colors.transparent,
              borderRadius: BorderRadius.circular(scaleFactor * 7),
              border: Border.all(color: (practiceExamViewModel.answeredQuestions.containsKey(questionId) && practiceExamViewModel.answeredQuestions[questionId] == slNo) ? AppColor.optionBorder : Colors.transparent, width: width * 0.005),
            ),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(scaleFactor * 7),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: (practiceExamViewModel.answeredQuestions.containsKey(questionId) && practiceExamViewModel.answeredQuestions[questionId] == slNo) ? AppColor.optionSlBackground : AppColor.optionSlBackgroundGrey,
                  ),
                  child: CustomText(text: slNo, color: (practiceExamViewModel.answeredQuestions.containsKey(questionId) && practiceExamViewModel.answeredQuestions[questionId] == slNo) ? Colors.white : AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w600),
                ),
                SizedBox(width: width * 0.03),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      (text.isNotEmpty) ? CustomText(text: text, color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w500) : const SizedBox(),
                      SizedBox(height: (optionImage.isNotEmpty) ? height * 0.01 : 0),
                      (optionImage.isNotEmpty) ? Image.network(
                        optionImage,
                        width: width * 0.3,
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return const ExamImageLoader(heightSize: 0.1);
                        },
                      ): const SizedBox(),
                    ],
                  )
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}