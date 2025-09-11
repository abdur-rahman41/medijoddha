import 'package:flutter/material.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/view_models/model_test/model_test_question_view_model.dart';
import 'package:medijoddha/views/model_test/widgets/exam/model_test_exam_body.dart';
import 'package:provider/provider.dart';

class ModelTestExam extends StatefulWidget {
  const ModelTestExam({super.key});

  @override
  State<ModelTestExam> createState() => _ModelTestExamState();
}

class _ModelTestExamState extends State<ModelTestExam> {

  ModelTestQuestionViewModel? modelTestQuestionViewModel;

  @override
  void didChangeDependencies() {
    modelTestQuestionViewModel = Provider.of<ModelTestQuestionViewModel>(context,listen: false);
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    modelTestQuestionViewModel!.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Column(
        children: [
          CustomTop(title: 'Model Test Exam'),
          ModelTestExamBody(),
        ],
      ),
    );
  }
}