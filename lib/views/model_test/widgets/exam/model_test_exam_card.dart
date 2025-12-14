import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/view_models/model_test/model_test_question_view_model.dart';
import 'package:medijoddha/views/model_test/widgets/exam/model_test_options.dart';
import 'package:provider/provider.dart';

class ModelTestExamCard extends StatelessWidget {
  final int index;
  const ModelTestExamCard({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    final modelTestQuestionViewModel = Provider.of<ModelTestQuestionViewModel>(context,listen: false);
    var question = modelTestQuestionViewModel.questions.first.questions![index];
    return Container(
      width: width,
      margin: EdgeInsets.symmetric(vertical: height * 0.02,horizontal: width * 0.05),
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
          Row(
            children: [
              Expanded(
                child: CustomText(text: 'Question: ${index+1}/${modelTestQuestionViewModel.questions.first.questions!.length}', color: AppColor.primaryColor, fontSize: 12, fontWeight: FontWeight.w500),
              ),
              SizedBox(width: width * 0.05),
              CustomText(text: 'MediJoddha', color: AppColor.primaryColor, fontSize: 12, fontWeight: FontWeight.w600)
            ],
          ),
          SizedBox(height: height * 0.02),
          CustomText(text: question.questionText ?? '', color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w600),
          SizedBox(height: height * 0.02),
          (question.questionImage != null)?
          Column(
            children: [
              Image.network(question.questionImage,width: width),
              SizedBox(height: height * 0.02),
            ],
          ): const SizedBox(),
          ModelTestOptions(slNo: 1,questionId: question.questionId!, text: question.option1 ?? '', correctAnswer: question.answer ?? ''),
          ModelTestOptions(slNo: 2,questionId: question.questionId!, text: question.option2 ?? '', correctAnswer: question.answer ?? ''),
          ModelTestOptions(slNo: 3,questionId: question.questionId!, text: question.option3 ?? '', correctAnswer: question.answer ?? ''),
          ModelTestOptions(slNo: 4,questionId: question.questionId!, text: question.option4 ?? '', correctAnswer: question.answer ?? ''),
          ModelTestOptions(slNo: 5,questionId: question.questionId!, text: question.option5 ?? '', correctAnswer: question.answer ?? '',),
        ],
      ),
    );
  }
}