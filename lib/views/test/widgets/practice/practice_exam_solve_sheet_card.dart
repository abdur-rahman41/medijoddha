import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/views/exam/widgets/mode/live/exam_image_loader.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/view_models/exam/exam_view_model.dart';
import 'package:medijoddha/view_models/practice_exam/practice_exam_submit_view_model.dart';
import 'package:medijoddha/views/exam/widgets/statics/exam_report_options.dart';
import 'package:medijoddha/views/favourite/widgets/favourite_icon.dart';
import 'package:medijoddha/views/test/widgets/practice/practice_exam_solve_sheet_option.dart';
import 'package:provider/provider.dart';

class PracticeExamSolveSheetCard extends StatelessWidget {
  final int id;
  final int subjectId;
  final String date;
  final String question;
  final String questionImage;
  final List<String> options;
  final List<String> optionImages;
  final String correctAnswer;
  final String description;
  final String descriptionImage;
  const PracticeExamSolveSheetCard({super.key, required this.id, required this.subjectId, required this.date, required this.question, required this.questionImage, required this.options, required this.optionImages, required this.description, required this.correctAnswer, required this.descriptionImage});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    List<String> optionsSl = ['A','B','C','D','E'];
    final practiceExamSubmitViewModel = Provider.of<PracticeExamSubmitViewModel>(context,listen: false);
    return Consumer<ExamViewModel>(
      builder: (context, examViewModel, child) {
        return Container(
          margin: EdgeInsets.symmetric(horizontal: width * 0.05,vertical: height * 0.01),
          padding: EdgeInsets.symmetric(horizontal: width * 0.03,vertical: height * 0.01),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(scaleFactor * 8),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.shade200,
                spreadRadius: 3,
                blurRadius: 3,
              )
            ]
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Icon(Icons.calendar_month_rounded,color: AppColor.boxText,size: scaleFactor * 20),
                  // SizedBox(width: width * 0.03),
                  // Expanded(
                  //   child: CustomText(text: TimeFormatter.convertDate(date), color: AppColor.boxText, fontSize: 12, fontWeight: FontWeight.w400),
                  // ),
                  (!practiceExamSubmitViewModel.answeredQuestions.containsKey(id)) ?
                  const CustomText(text: 'Skipped', color: Colors.grey, fontSize: 12, fontWeight: FontWeight.w700) :
                  (practiceExamSubmitViewModel.answeredQuestions.containsKey(id) && practiceExamSubmitViewModel.answeredQuestions[id] == correctAnswer) ?
                  const CustomText(text: 'Correct', color: Colors.green, fontSize: 12, fontWeight: FontWeight.w700) :
                  const CustomText(text: 'Wrong', color: Colors.red, fontSize: 12, fontWeight: FontWeight.w700),
                  FavouriteIcon(subjectId: subjectId, questionId: id),
                ],
              ),
              SizedBox(height: height * 0.02),
              CustomText(text: question, color: AppColor.textColor, fontSize: 16, fontWeight: FontWeight.w700),
              SizedBox(height: height * 0.01),
              (questionImage.isNotEmpty)?
              Column(
                children: [
                  GestureDetector(
                    onTap: (){
                      GoRouter.of(context).pushNamed(RouteConstants.imageView, pathParameters: {'imageUrl' : questionImage});
                    },
                    child: Image.network(
                      questionImage,
                      width: width,
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return const ExamImageLoader();
                      },
                    ),
                  ),
                  SizedBox(height: height * 0.02),
                ],
              ): const SizedBox(),
              ListView.builder(
                shrinkWrap: true,
                itemCount: options.length,
                padding: EdgeInsets.zero,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return (options[index].isEmpty  && optionImages[index].isEmpty) ? const SizedBox() :
                  PracticeExamSolveSheetOption(slNo: optionsSl[index], option: options[index], optionImage: optionImages[index], givenAnswer: practiceExamSubmitViewModel.answeredQuestions[id] ?? '', isCorrectAnswer: examViewModel.showAnswer && optionsSl[index]==correctAnswer);
                },
              ),
              SizedBox(height: height * 0.01),
              CustomText(text: 'Description', color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w600),
              SizedBox(height: height * 0.01),
              CustomText(text: description, color: AppColor.textColor, fontSize: 12, fontWeight: FontWeight.w400),
              SizedBox(height: height * 0.01),
              (descriptionImage.isNotEmpty)?
              Column(
                children: [
                  GestureDetector(
                    onTap: (){
                      GoRouter.of(context).pushNamed(RouteConstants.imageView, pathParameters: {'imageUrl' : descriptionImage});
                    },
                    child: Image.network(
                      descriptionImage,
                      width: width,
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return const ExamImageLoader();
                      },
                    ),
                  ),
                  SizedBox(height: height * 0.02),
                ],
              ): const SizedBox(),
              ExamReportOptions(questionId: id),
            ],
          ),
        );
      },
    );
  }
}