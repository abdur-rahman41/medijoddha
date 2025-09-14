import 'package:flutter/material.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/view_models/doubt_clear_question/doubt_question_view_model.dart';
import 'package:medijoddha/views/doubt_clear_question/widgets/questions/doubt_question_card.dart';
import 'package:medijoddha/views/doubt_clear_question/widgets/questions/doubt_question_loading.dart';
import 'package:provider/provider.dart';

class DoubtClear extends StatefulWidget {
  const DoubtClear({super.key});

  @override
  State<DoubtClear> createState() => _DoubtClearState();
}

class _DoubtClearState extends State<DoubtClear> {

  DoubtQuestionViewModel? doubtQuestionViewModel;

  @override
  void didChangeDependencies() {
    doubtQuestionViewModel = Provider.of<DoubtQuestionViewModel>(context,listen: false);
    super.didChangeDependencies();
  }

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_){
      doubtQuestionViewModel!.fetchDoubtQuestion();
      doubtQuestionViewModel!.addListener(doubtQuestionViewModel!.onMaxScroll);
    });
    super.initState();
  }

  @override
  void dispose() {
    doubtQuestionViewModel!.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const CustomTop(title: 'Doubt Clear Questions'),
          Expanded(
            child: Consumer<DoubtQuestionViewModel>(
              builder: (context, doubtQuestionViewModel, child) {
                return doubtQuestionViewModel.uiStatus == UiStatus.success && doubtQuestionViewModel.doubtQuestions.first.questions!.isNotEmpty ?
                ListView.builder(
                  shrinkWrap: true,
                  padding: EdgeInsets.zero,
                  itemCount: doubtQuestionViewModel.doubtQuestions.first.questions!.length,
                  itemBuilder: (context, index) {
                    return DoubtQuestionCard(index: index,questions: doubtQuestionViewModel.doubtQuestions.first.questions![index]);
                  },
                ) : doubtQuestionViewModel.uiStatus == UiStatus.loading ?
                const DoubtQuestionLoading() : 
                const Center(
                  child: CustomText(text: 'No Question Found Right Now.', color: Colors.red, fontSize: 14, fontWeight: FontWeight.w600),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}