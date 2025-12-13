import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/data/time_formatter.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/view_models/exam/exam_view_model.dart';
import 'package:medijoddha/view_models/practice_exam/practice_exam_submit_view_model.dart';
import 'package:medijoddha/view_models/test/timer_controller_view_model.dart';
import 'package:provider/provider.dart';

class PracticeExamTop extends StatefulWidget {
  const PracticeExamTop({super.key});

  @override
  State<PracticeExamTop> createState() => _PracticeExamTopState();
}

class _PracticeExamTopState extends State<PracticeExamTop> {

  TimerControllerViewModel? timerControllerViewModel;
  PracticeExamSubmitViewModel? practiceExamSubmitViewModel;
  ExamViewModel? examViewModel;

  @override
  void didChangeDependencies() {
    timerControllerViewModel = Provider.of<TimerControllerViewModel>(context,listen: false);
    practiceExamSubmitViewModel = Provider.of<PracticeExamSubmitViewModel>(context,listen: false);
    examViewModel = Provider.of<ExamViewModel>(context,listen: false);
    super.didChangeDependencies();
  }

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_){
      //need to be changed
      if(examViewModel!.isExamMode){
        timerControllerViewModel!.countdownController(practiceExamSubmitViewModel!.timeDuration);
        timerControllerViewModel!.start(()=>practiceExamSubmitViewModel!.submitAnswerOnPressed(context));
      }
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
    double scaleFactor = width/Screen.designWidth;
    return Consumer<ExamViewModel>(
      builder: (context, examViewModel, child) {
        return examViewModel.isExamMode ?
        Container(
          padding: EdgeInsets.only(top: height * 0.05, bottom:  height * 0.02,left: width * 0.05,right: width * 0.05),
          decoration: BoxDecoration(
            color: Colors.transparent,
            border: Border(
              bottom: BorderSide(color: Colors.grey.shade200,width: width * 0.007),
            )
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CustomText(text: 'Start Time', color: AppColor.textColor, fontSize: 12, fontWeight: FontWeight.w500),
                  SizedBox(height: height * 0.002),
                  CustomText(text: TimeFormatter.convertTime(DateTime.now().toString().split(' ')[1].split(':')[0], DateTime.now().toString().split(' ')[1].split(':')[1]), color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w600),
                ],
              ),
              SizedBox(width: width * 0.03),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const CustomText(text: 'Time Remaining', color: Colors.blue, fontSize: 13, fontWeight: FontWeight.w600),
                    SizedBox(height: height * 0.002),
                    Consumer<TimerControllerViewModel>(
                      builder: (context, timerControllerViewModel, child) {
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.access_time_rounded,color: AppColor.primaryColor,size: scaleFactor * 25),
                            SizedBox(width: width * 0.01),
                            CustomText(text: timerControllerViewModel.formattedTime, color: Colors.red, fontSize: 20, fontWeight: FontWeight.w600),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(width: width * 0.03),
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CustomText(text: 'End Time', color: AppColor.textColor, fontSize: 12, fontWeight: FontWeight.w500),
                  SizedBox(height: height * 0.002),
                  CustomText(text: TimeFormatter.calculateFutureTime('50'), color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w600),
                ],
              ),
            ],
          ),
        ): const CustomTop(title: 'Chapter Wise Exam');
      },
    );
  }
}