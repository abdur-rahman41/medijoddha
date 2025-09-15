import 'package:flutter/material.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/view_models/doubt_clear_question/doubt_question_answer_view_model.dart';
import 'package:medijoddha/view_models/doubt_clear_question/doubt_question_view_model.dart';
import 'package:medijoddha/views/doubt_clear_question/widgets/details/question.dart';
import 'package:medijoddha/views/doubt_clear_question/widgets/details/replies.dart';
import 'package:provider/provider.dart';

class DoubtClearDetails extends StatefulWidget {
  const DoubtClearDetails({super.key});

  @override
  State<DoubtClearDetails> createState() => _DoubtClearDetailsState();
}

class _DoubtClearDetailsState extends State<DoubtClearDetails> {

  DoubtQuestionAnswerViewModel? doubtQuestionAnswerViewModel;

  @override
  void didChangeDependencies() {
    doubtQuestionAnswerViewModel = Provider.of<DoubtQuestionAnswerViewModel>(context,listen: false);
    super.didChangeDependencies();
  }

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_){
      final doubtQuestionViewModel = Provider.of<DoubtQuestionViewModel>(context,listen: false);
      doubtQuestionAnswerViewModel!.fetchAnswer(doubtQuestionViewModel.doubtQuestions.first.questions![doubtQuestionViewModel.questionIndex!].id!);
    });
    super.initState();
  }

  @override
  void dispose() {
    doubtQuestionAnswerViewModel!.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Column(
        children: [
          CustomTop(title: 'Question Details'),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Question(),
                  Replies(),
                ],
              ),
            )
          ),
        ],
      ),
    );
  }
}