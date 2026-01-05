import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/views/exam/widgets/mode/live/exam_image_loader.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';

class PracticeExamSolveSheetOption extends StatelessWidget {
  final String slNo;
  final String option;
  final String optionImage;
  final String givenAnswer;
  final bool isCorrectAnswer;
  const PracticeExamSolveSheetOption({super.key, required this.slNo, required this.option, required this.optionImage, required this.givenAnswer, required this.isCorrectAnswer});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    return Container(
      width: width,
      padding: EdgeInsets.symmetric(vertical: height * 0.005,horizontal: width * 0.03),
      decoration: BoxDecoration(
        color: isCorrectAnswer ? AppColor.optionBackground : Colors.transparent,
        borderRadius: BorderRadius.circular(scaleFactor * 7),
        border: Border.all(color: isCorrectAnswer ? AppColor.optionBorder : Colors.transparent, width: width * 0.005)
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(scaleFactor * 7),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isCorrectAnswer ? AppColor.optionSlBackground : AppColor.optionSlBackgroundGrey,
            ),
            child: CustomText(text: slNo, color: isCorrectAnswer ? Colors.white : AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w600),
          ),
          SizedBox(width: width * 0.03),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                (option.isNotEmpty) ? CustomText(text: option, color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w500) : const SizedBox(),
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
            ),
          ),
          SizedBox(width: width * 0.03),
          givenAnswer == slNo ?
          Icon(Icons.check_circle,color: AppColor.primaryColor, size: scaleFactor * 20) : const SizedBox()
        ],
      ),
    );
  }
}