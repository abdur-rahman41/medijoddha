import 'package:flutter/material.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/view_models/live_exam/live_exam_result_view_model.dart';
import 'package:medijoddha/views/Live_exam/widgets/live_result_card.dart';
import 'package:medijoddha/views/Live_exam/widgets/live_result_loading.dart';
import 'package:provider/provider.dart';

class LiveExamResult extends StatefulWidget {
  const LiveExamResult({super.key});

  @override
  State<LiveExamResult> createState() => _LiveExamResultState();
}

class _LiveExamResultState extends State<LiveExamResult> {

  LiveExamResultViewModel? liveExamResultViewModel;

  @override
  void didChangeDependencies() {
    liveExamResultViewModel = Provider.of<LiveExamResultViewModel>(context,listen: false);
    super.didChangeDependencies();
  }

  @override
  void initState() {
    liveExamResultViewModel!.fetchResult();
    super.initState();
  }

  @override
  void dispose() {
    liveExamResultViewModel!.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double width = Screen.screenWidth(context);
    return Scaffold(
      body: Column(
        children: [
          const CustomTop(title: 'Live Exam Result'),
          Expanded(
            child: Consumer<LiveExamResultViewModel>(
              builder: (context, liveExamResultViewModel, child) {
                return liveExamResultViewModel.uiStatus == UiStatus.success && liveExamResultViewModel.result.isNotEmpty && liveExamResultViewModel.result.first.liveTests!.isNotEmpty ?
                ListView.builder(
                  shrinkWrap: true,
                  padding: EdgeInsets.zero,
                  itemCount: liveExamResultViewModel.result.first.liveTests!.length,
                  itemBuilder: (context, index) {
                    var result = liveExamResultViewModel.result.first.liveTests![index];
                    return LiveResultCard(
                      correctAnswer: result.rightAnswer.toString(), 
                      wrongAnswer: result.wrongAnswer.toString(), 
                      skipped: result.skipped.toString(), 
                      mark: result.marks.toString(),
                    );
                  },
                ) : liveExamResultViewModel.uiStatus == UiStatus.loading ?
                const LiveResultLoading() : 
                Center(
                  child: Padding(
                    padding: EdgeInsetsGeometry.symmetric(horizontal: width * 0.05),
                    child: const CustomText(text: 'Your result does not found', color: Colors.red, fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}