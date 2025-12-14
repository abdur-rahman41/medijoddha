import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/data/time_formatter.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/exam/live/exam_details_dialog.dart';
import 'package:medijoddha/reusable/exam/live/exam_image_loader.dart';
import 'package:medijoddha/reusable/exam/live/exam_option.dart';
import 'package:medijoddha/reusable/exam/live/exam_report_bottom_sheet.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/view_models/exam/exam_view_model.dart';
import 'package:medijoddha/views/favourite/widgets/favourite_icon.dart';
import 'package:provider/provider.dart';

class ExamDetailsCard extends StatelessWidget {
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
  const ExamDetailsCard({super.key, required this.id, required this.subjectId, required this.date, required this.question, required this.questionImage, required this.options, required this.optionImages, required this.description, required this.correctAnswer, required this.descriptionImage});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    List<String> optionsSl = ['A','B','C','D','E'];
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
                children: [
                  Icon(Icons.calendar_month_rounded,color: AppColor.boxText,size: scaleFactor * 20),
                  SizedBox(width: width * 0.03),
                  Expanded(
                    child: CustomText(text: TimeFormatter.convertDate(date), color: AppColor.boxText, fontSize: 12, fontWeight: FontWeight.w400),
                  ),
                  SizedBox(width: width * 0.03),
                  FavouriteIcon(subjectId: subjectId, questionId: id),
                  //CustomText(text: 'MediJoddha', color: AppColor.primaryColor, fontSize: 12, fontWeight: FontWeight.w700),
                ],
              ),
              SizedBox(height: height * 0.02),
              CustomText(text: question, color: AppColor.textColor, fontSize: 16, fontWeight: FontWeight.w700),
              SizedBox(height: height * 0.01),
              (questionImage.isNotEmpty)?
              Column(
                children: [
                  Image.network(
                    questionImage,
                    width: width,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return const ExamImageLoader();
                    },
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
                  ExamOption(slNo: optionsSl[index], option: options[index], optionImage: optionImages[index], isCorrectAnswer: examViewModel.showAnswer && optionsSl[index]==correctAnswer);
                },
              ),
              SizedBox(height: height * 0.01),
              examViewModel.showDescription ?
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(text: 'Description', color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w700),
                  CustomText(text: description, color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w400),
                  (descriptionImage.isNotEmpty) ?
                  Column(
                    children: [
                      SizedBox(height: height * 0.01),
                      Image.network(
                        descriptionImage,
                        width: width,
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return const ExamImageLoader();
                        },
                      ),
                    ],
                  ): const SizedBox(),
                  SizedBox(height: height * 0.02),
                ],
              ) : const SizedBox(),
              examViewModel.showOptions ?
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: GestureDetector(
                      onTap: (){
                        examReportBottomSheet(context);
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: width * 0.03,vertical: height * 0.005),
                        decoration: BoxDecoration(
                          color: Colors.transparent,
                          border: Border.all(color: Colors.grey.shade300),
                          borderRadius: BorderRadius.circular(scaleFactor * 100),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CustomText(text: 'Report', color: AppColor.textColor, fontSize: 10, fontWeight: FontWeight.w400),
                            SizedBox(width: width * 0.02),
                            Icon(Icons.flag,color: Colors.red,size: scaleFactor * 12),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: width * 0.01),
                  Flexible(
                    child: GestureDetector(
                      onTap: (){
                        examReportBottomSheet(context);
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: width * 0.03,vertical: height * 0.005),
                        decoration: BoxDecoration(
                          color: Colors.transparent,
                          border: Border.all(color: Colors.grey.shade300),
                          borderRadius: BorderRadius.circular(scaleFactor * 100),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CustomText(text: 'Statics', color: AppColor.textColor, fontSize: 10, fontWeight: FontWeight.w400),
                            SizedBox(width: width * 0.02),
                            Icon(Icons.trending_up,color: Colors.green,size: scaleFactor * 12),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: width * 0.01),
                  Flexible(
                    child: GestureDetector(
                      onTap: (){
                        examDetailsDialog(context);
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: width * 0.03,vertical: height * 0.005),
                        decoration: BoxDecoration(
                          color: Colors.transparent,
                          border: Border.all(color: Colors.grey.shade300),
                          borderRadius: BorderRadius.circular(scaleFactor * 100),
                        ),
                        child: Row(
                          children: [
                            CustomText(text: 'Details', color: AppColor.textColor, fontSize: 10, fontWeight: FontWeight.w400),
                            SizedBox(width: width * 0.02),
                            Icon(Icons.format_align_right_outlined,color: AppColor.primaryColor,size: scaleFactor * 12),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: width * 0.01),
                  Flexible(
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: width * 0.04,vertical: height * 0.005),
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(scaleFactor * 100),
                      ),
                      child: Icon(Icons.favorite_border,size: scaleFactor * 15,color: Colors.pink),
                    ),
                  ),
                ],
              ): const SizedBox(),
            ],
          ),
        );
      },
    );
  }
}