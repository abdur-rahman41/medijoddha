import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/data/time_formatter.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/view_models/model_test/model_test_question_view_model.dart';
import 'package:medijoddha/view_models/test/test_result_submit_view_model.dart';
import 'package:medijoddha/view_models/test/timer_controller_view_model.dart';
import 'package:provider/provider.dart';

class ModelTestTop extends StatefulWidget {
  const ModelTestTop({super.key});

  @override
  State<ModelTestTop> createState() => _ModelTestTopState();
}

class _ModelTestTopState extends State<ModelTestTop> {

  TimerControllerViewModel? timerControllerViewModel;
  ModelTestQuestionViewModel? modelTestQuestionViewModel;
  TestResultSubmitViewModel? testResultSubmitViewModel;

  @override
  void didChangeDependencies() {
    modelTestQuestionViewModel = Provider.of<ModelTestQuestionViewModel>(context,listen: false);
    timerControllerViewModel = Provider.of<TimerControllerViewModel>(context,listen: false);
    testResultSubmitViewModel = Provider.of<TestResultSubmitViewModel>(context,listen: false);
    super.didChangeDependencies();
  }

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_){
      timerControllerViewModel!.countdownController(modelTestQuestionViewModel!.questions.first.questions![0].timeSeconds!);
      //timerControllerViewModel!.start(()=> testResultSubmitViewModel!.submitAnswerOnPressed(context));
    });
    super.initState();
  }

  @override
  void dispose() {
    timerControllerViewModel!.disposeTimer();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    var question = modelTestQuestionViewModel!.questions.first.questions![0];
    String currentTime = DateFormat('hh:mm a').format(DateTime.now());
    String futureTime = TimeFormatter.calculateFutureTime(question.timeSeconds.toString());
    return Container(
      padding: EdgeInsets.only(top: height * 0.05,bottom: height * 0.02,left: width * 0.05,right: width * 0.05),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade200,width: width * 0.007),
        )
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CustomText(text: 'Start Time', color: AppColor.textColor, fontSize: 12, fontWeight: FontWeight.w500),
              SizedBox(height: height * 0.002),
              CustomText(text: currentTime, color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w600),
            ],
          ),
          SizedBox(width: width * 0.05),
          Expanded(
            child: Column(
              children: [
                const CustomText(text: 'Time Remaining', color: Colors.blue, fontSize: 14, fontWeight: FontWeight.w600),
                SizedBox(height: height * 0.002),
                Consumer<TimerControllerViewModel>(
                  builder: (context, timerControllerViewModel, child) {
                    return CustomText(text: timerControllerViewModel.formattedTime, color: Colors.red, fontSize: 20, fontWeight: FontWeight.w600);
                  },
                ),
              ],
            )
          ),
          SizedBox(width: width * 0.05),
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CustomText(text: 'End Time', color: AppColor.textColor, fontSize: 12, fontWeight: FontWeight.w500),
              SizedBox(height: height * 0.002),
              CustomText(text: futureTime, color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w600),
            ],
          ),
        ],
      ),
    );
  }
}