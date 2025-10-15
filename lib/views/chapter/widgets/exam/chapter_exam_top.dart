import 'package:flutter/material.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/view_models/test/timer_controller_view_model.dart';
import 'package:provider/provider.dart';

class ChapterExamTop extends StatefulWidget {
  const ChapterExamTop({super.key});

  @override
  State<ChapterExamTop> createState() => _ChapterExamTopState();
}

class _ChapterExamTopState extends State<ChapterExamTop> {

  TimerControllerViewModel? timerControllerViewModel;

  @override
  void didChangeDependencies() {
    timerControllerViewModel = Provider.of<TimerControllerViewModel>(context,listen: false);
    super.didChangeDependencies();
  }

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_){
      timerControllerViewModel!.countdownController(50);
      timerControllerViewModel!.start();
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
    return Padding(
      padding: EdgeInsets.only(top: height * 0.05, bottom:  height * 0.02,left: width * 0.05,right: width * 0.05),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const CustomText(text: 'Time Remaining', color: Colors.blue, fontSize: 14, fontWeight: FontWeight.w600),
          SizedBox(height: height * 0.002),
          Consumer<TimerControllerViewModel>(
            builder: (context, timerControllerViewModel, child) {
              return CustomText(text: timerControllerViewModel.formattedTime, color: Colors.red, fontSize: 20, fontWeight: FontWeight.w600);
            },
          ),
        ],
      ),
    );
  }
}