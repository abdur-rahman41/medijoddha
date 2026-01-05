import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/views/exam/widgets/mode/live/exam_image_loader.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/view_models/practice_exam/practice_exam_view_model.dart';
import 'package:medijoddha/views/practice_exam/widgets/practice_exam_option.dart';
import 'package:provider/provider.dart';

class PracticeExamCard extends StatelessWidget {
  final int index;
  const PracticeExamCard({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    final practiceExamViewModel = Provider.of<PracticeExamViewModel>(context,listen: false);
    var question = practiceExamViewModel.questions.first.questions![index];
    return Container(
      width: width,
      margin: EdgeInsets.symmetric(vertical: height * 0.01,horizontal: width * 0.05),
      padding: EdgeInsets.symmetric(horizontal: width * 0.05,vertical: height * 0.02),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(scaleFactor * 5),
        boxShadow: const[
          BoxShadow(
            color: Color.fromRGBO(0, 0, 0, 0.25),
            blurRadius: 5,
            spreadRadius: 0,
          ),
        ]
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(text: 'Question: ${index+1}/${practiceExamViewModel.questions.first.questions!.length}', color: AppColor.primaryColor, fontSize: 12, fontWeight: FontWeight.w500),
          SizedBox(height: height * 0.02),
          CustomText(text: question.question.toString(), color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w600),
          SizedBox(height: height * 0.02),
          (question.questionImage != null)?
          Column(
            children: [
              Image.network(
                question.questionImage!,
                width: width,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return const ExamImageLoader();
                },
              ),
              SizedBox(height: height * 0.02),
            ],
          ): const SizedBox(),
          (question.option1 != null || question.option1Image != null) ? PracticeExamOption(slNo: 'A',questionId: question.id!, text: question.option1 ?? '', answerOption: question.answer ?? '', optionImage: question.option1Image ?? '') : const SizedBox(),
          (question.option2 != null || question.option2Image != null) ? PracticeExamOption(slNo: 'B',questionId: question.id!, text: question.option2 ?? '', answerOption: question.answer ?? '', optionImage: question.option2Image ?? '') : const SizedBox(),
          (question.option3 != null || question.option3Image != null) ? PracticeExamOption(slNo: 'C',questionId: question.id!, text: question.option3 ?? '', answerOption: question.answer ?? '', optionImage: question.option3Image ?? '') : const SizedBox(),
          (question.option4 != null || question.option4Image != null) ? PracticeExamOption(slNo: 'D',questionId: question.id!, text: question.option4 ?? '', answerOption: question.answer ?? '', optionImage: question.option4Image ?? '') : const SizedBox(),
          (question.option5 != null || question.option5Image != null) ? PracticeExamOption(slNo: 'E',questionId: question.id!, text: question.option5 ?? '', answerOption: question.answer ?? '', optionImage: question.option5Image ?? '') : const SizedBox(),
        ],
      ),
    );
  }
}