import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/data/time_formatter.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/button/primary_button.dart';
import 'package:medijoddha/views/exam/widgets/mode/live/exam_warning.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/view_models/model_test/model_test_question_view_model.dart';
import 'package:medijoddha/view_models/test/test_result_submit_view_model.dart';
import 'package:medijoddha/views/model_test/widgets/exam/model_test_exam_body.dart';
import 'package:medijoddha/views/model_test/widgets/exam/model_test_top.dart';
import 'package:provider/provider.dart';

class ModelTestExam extends StatefulWidget {
  const ModelTestExam({super.key});

  @override
  State<ModelTestExam> createState() => _ModelTestExamState();
}

class _ModelTestExamState extends State<ModelTestExam> {

  ModelTestQuestionViewModel? modelTestQuestionViewModel;
  TestResultSubmitViewModel? testResultSubmitViewModel;

  @override
  void didChangeDependencies() {
    modelTestQuestionViewModel = Provider.of<ModelTestQuestionViewModel>(context,listen: false);
    testResultSubmitViewModel = Provider.of<TestResultSubmitViewModel>(context,listen: false);
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    modelTestQuestionViewModel!.clear();
    testResultSubmitViewModel!.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    return Scaffold(
      body: Column(
        children: [
          const ModelTestTop(),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: height * 0.02),
                  modelTestQuestionViewModel!.questions.isNotEmpty && modelTestQuestionViewModel!.questions.first.questions!.isNotEmpty ?
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CustomText(text: 'Exam Name: ${modelTestQuestionViewModel!.modelTestName}', color: Colors.blue, fontSize: 12, fontWeight: FontWeight.w500),
                              SizedBox(height: height * 0.002),
                              CustomText(text: 'Total Question: ${modelTestQuestionViewModel!.questions.first.questions!.length}', color: AppColor.textColor, fontSize: 12, fontWeight: FontWeight.w500),
                            ],
                          )
                        ),
                        SizedBox(width: width * 0.05),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            CustomText(text: 'Time: ${TimeFormatter.convertSecondtoMinute(modelTestQuestionViewModel!.questions.first.questions![0].timeSeconds.toString())} min', color: Colors.red, fontSize: 12, fontWeight: FontWeight.w500),
                            SizedBox(height: height * 0.002),
                            CustomText(text: 'Date: ${TimeFormatter.convertDate(DateTime.now().toString())}', color: AppColor.textColor, fontSize: 12, fontWeight: FontWeight.w500),
                          ],
                        ),
                      ],
                    ),
                  ): const SizedBox(),
                  SizedBox(height: height * 0.01),
                  modelTestQuestionViewModel!.questions.isNotEmpty && modelTestQuestionViewModel!.questions.first.questions!.isNotEmpty ?
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                    child: CustomText(text: '${modelTestQuestionViewModel!.questions.first.questions![0].negativeMarkingPercent} mark will deducted for every wrong answer', color: AppColor.textColor, fontSize: 10, fontWeight: FontWeight.w500),
                  ) : const SizedBox(),
                  const ModelTestExamBody(),
                ],
              ),
            )
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: width * 0.05,vertical: height * 0.02),
        child: PrimaryButton(
          onPressed: (){
            examWarning(context);
          }, 
          title: 'Submit'
        ),
      ),
    );
  }
}