import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/data/time_formatter.dart';
import 'package:medijoddha/resources/images/app_images.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/view_models/doubt_clear_question/doubt_question_view_model.dart';
import 'package:provider/provider.dart';

class Question extends StatelessWidget {
  const Question({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    final doubtQuestionViewModel = Provider.of<DoubtQuestionViewModel>(context,listen: false);
    return Container(
      width: width,
      padding: EdgeInsets.symmetric(vertical: height * 0.02,horizontal: width * 0.05),
      decoration:const  BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Color.fromRGBO(0, 0, 0, 0.25),
            blurRadius: 3,
            spreadRadius: 0,
          ),
        ]
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: scaleFactor * 25,
                backgroundColor: Colors.grey.shade200,
                backgroundImage: AssetImage(AppImages.userAvatarGirl),
              ),
              SizedBox(width: width * 0.03),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(text: doubtQuestionViewModel.doubtQuestions.first.questions![doubtQuestionViewModel.questionIndex!].name.toString(), color: AppColor.primaryColor, fontSize: 13, fontWeight: FontWeight.w600),
                    SizedBox(height: height * 0.002),
                    CustomText(text: TimeFormatter.convertBackendDate(doubtQuestionViewModel.doubtQuestions.first.questions![doubtQuestionViewModel.questionIndex!].createdAt.toString()), color: AppColor.textColor, fontSize: 10, fontWeight: FontWeight.w500),
                  ],
                ),
              ),
              // SizedBox(width: width * 0.03),
              // Icon(Icons.more_horiz,color: AppColor.textColor,size: scaleFactor * 20),
              SizedBox(width: width * 0.03),
              GestureDetector(
                onTap: (){
                  GoRouter.of(context).pop();
                },
                child: Icon(Icons.clear,color: AppColor.textColor,size: scaleFactor * 20),
              ),
            ],
          ),
          SizedBox(height: height * 0.02),
          CustomText(text: doubtQuestionViewModel.doubtQuestions.first.questions![doubtQuestionViewModel.questionIndex!].question.toString(), color: AppColor.textColor, fontSize: 13, fontWeight: FontWeight.w400),
          SizedBox(height: height * 0.02),
          doubtQuestionViewModel.doubtQuestions.first.questions![doubtQuestionViewModel.questionIndex!].image != null ?
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(scaleFactor * 7),
              boxShadow: const [
                BoxShadow(
                  color: Color.fromRGBO(0, 0, 0, 0.25),
                  spreadRadius: 0,
                  blurRadius: 3,
                )
              ]
            ),
            child: Image.network(doubtQuestionViewModel.doubtQuestions.first.questions![doubtQuestionViewModel.questionIndex!].image.toString(),width: width),
          ) : const SizedBox(),
        ],
      ),
    );
  }
}