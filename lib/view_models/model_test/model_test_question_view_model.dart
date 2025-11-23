import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/model/model_test/model_test_question_model.dart';
import 'package:medijoddha/repository/model_test/model_test_question_repository.dart';
import 'package:medijoddha/reusable/widgets/error_message.dart';
import 'package:medijoddha/reusable/widgets/main_loading.dart';
import 'package:medijoddha/view_models/test/test_result_submit_view_model.dart';
import 'package:provider/provider.dart';

class ModelTestQuestionViewModel extends ChangeNotifier{

  List<ModelTestQuestionModel> questions = <ModelTestQuestionModel>[];
  Map<int,String> answeredQuestions = <int,String>{};
  UiStatus uiStatus = UiStatus.initial;
  String message = '';
  final _modelTestQuestionRepository = ModelTestQuestionRepository();
  int? modelTestId;
  String modelTestName = '';

  Future<void> fetchQuestionOnPressed(BuildContext context) async{
    final navigator = Navigator.of(context);
    final goRouter = GoRouter.of(context);
    final testResultSubmitViewModel = Provider.of<TestResultSubmitViewModel>(context,listen: false);
    mainLoading(context);
    await _fetchQuestions();
    navigator.pop();
    if(uiStatus == UiStatus.success && questions.first.questions!.isNotEmpty){
      if(questions.isNotEmpty){
        testResultSubmitViewModel.testId = questions.first.questions!.first.modelTestId;
        testResultSubmitViewModel.timeDuration = questions.first.questions!.first.timeSeconds;
        testResultSubmitViewModel.totalQuestion = questions.first.questions!.length;
        testResultSubmitViewModel.negativeMarkPercentage = double.parse(questions.first.questions!.first.negativeMarkingPercent.toString());
        goRouter.pushNamed(RouteConstants.modelTestExam);
      }else{
        errorMessage('No question available right now');
      }
    }else if(uiStatus == UiStatus.success && questions.first.questions!.isEmpty){
      errorMessage('No Exam Found');
    }else{
      errorMessage(message);
    }
  }

  Future<void> _fetchQuestions() async{
    try{
      uiStatus = UiStatus.loading;
      var response = await _modelTestQuestionRepository.fetchModelTestQuestion(modelTestId!);
      questions.add(response);
      uiStatus = UiStatus.success;
    }on Failure catch(error){
      uiStatus = UiStatus.error;
      message = error.message;
      debugPrint('Error on fetch model test question: $message');
    }catch(error){
      uiStatus = UiStatus.error;
      message = 'Something went wrong.Please try again';
      debugPrint('Error on fetch model test question: ${error.toString()}');
    }
  }

  void answer(int questionId,String answer){
    answeredQuestions[questionId] = answer;
    notifyListeners();
  }

  void clear(){
    uiStatus = UiStatus.initial;
    message = '';
    questions.clear();
    answeredQuestions.clear();
  }

}