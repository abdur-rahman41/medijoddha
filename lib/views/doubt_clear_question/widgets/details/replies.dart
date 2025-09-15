import 'package:flutter/material.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/images/app_images.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/view_models/doubt_clear_question/doubt_question_answer_view_model.dart';
import 'package:medijoddha/views/doubt_clear_question/widgets/details/replies_card.dart';
import 'package:medijoddha/views/doubt_clear_question/widgets/details/replies_loading.dart';
import 'package:provider/provider.dart';

class Replies extends StatelessWidget {
  const Replies({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    return Column(
      children: [
        SizedBox(height: height * 0.02),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.05),
          child: Row(
            children: [
              CustomText(text: 'All Replies', color: AppColor.textColor, fontSize: 16, fontWeight: FontWeight.w600),
              SizedBox(width: width * 0.03),
              Icon(Icons.keyboard_arrow_down_rounded,size: scaleFactor * 20,color: AppColor.textColor),
            ],
          ),
        ),
        SizedBox(height: height * 0.02),
        Consumer<DoubtQuestionAnswerViewModel>(
          builder: (context, doubtQuestionAnswerViewModel, child) {
            return doubtQuestionAnswerViewModel.uiStatus == UiStatus.success && doubtQuestionAnswerViewModel.answers.isNotEmpty && doubtQuestionAnswerViewModel.answers.first.answers!.isNotEmpty ?
            ListView.builder(
              shrinkWrap: true,
              itemCount: doubtQuestionAnswerViewModel.answers.first.answers!.length,
              padding: EdgeInsets.zero,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                var answers = doubtQuestionAnswerViewModel.answers.first.answers![index];
                return RepliesCard(
                  userAvatar: AppImages.userAvatar, 
                  userName: 'Rashidatul Kobra',
                  time: answers.updatedAt!.split('T')[0], 
                  comment: answers.answer.toString(),
                  answerImage: answers.image ?? '',
                );
              },
            ): doubtQuestionAnswerViewModel.uiStatus == UiStatus.loading ?
            const RepliesLoading() :
            Center(
              child: Padding(
                padding: EdgeInsetsGeometry.symmetric(horizontal: width * 0.05,vertical: height * 0.05),
                child: const CustomText(text: 'No answer found right now', color: Colors.red, fontSize: 16, fontWeight: FontWeight.w600),
              ),
            );
          },
        ),
      ],
    );
  }
}