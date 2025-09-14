import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/model/double_clear_question/doubt_clear_question_model.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/images/app_images.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/view_models/doubt_clear_question/doubt_question_view_model.dart';
import 'package:provider/provider.dart';

class DoubtQuestionCard extends StatelessWidget {
  final int index;
  final Questions questions;
  const DoubtQuestionCard({super.key, required this.index, required this.questions});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    final doubtQuestionViewModel = Provider.of<DoubtQuestionViewModel>(context,listen: false);
    return GestureDetector(
      onTap: (){
        doubtQuestionViewModel.questionIndex = index;
        GoRouter.of(context).pushNamed(RouteConstants.doubtClearDetails);
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: width * 0.05,vertical: height * 0.01),
        padding: EdgeInsets.symmetric(horizontal: width * 0.05,vertical: height * 0.02),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(scaleFactor * 5),
          boxShadow: const[
            BoxShadow(
              color: Color.fromRGBO(0, 0, 0, 0.25),
              blurRadius: 5,
              spreadRadius: 0,
            )
          ]
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(text: questions.name.toString(), color: AppColor.primaryColor, fontSize: 14, fontWeight: FontWeight.w600),
            SizedBox(height: height * 0.01),
            CustomText(text: questions.question.toString(), color: AppColor.textColor, fontSize: 12, fontWeight: FontWeight.w400),
            SizedBox(height: height * 0.02),
            questions.image != null ?
            ClipRRect(
              borderRadius: BorderRadius.circular(scaleFactor * 7),
              child: Image.network(AppImages.graph,width: width),
            ) : const SizedBox(),
            SizedBox(height: height * 0.02),
            Align(
              alignment: Alignment.centerRight,
              child: CustomText(text: questions.updatedAt!.split('T')[0], color: AppColor.textColor, fontSize: 10, fontWeight: FontWeight.w400),
            )
          ],
        ),
      ),
    );
  }
}