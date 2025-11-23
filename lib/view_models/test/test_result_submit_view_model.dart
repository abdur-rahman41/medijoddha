import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/model/test/test_result_submit_model.dart';
import 'package:medijoddha/repository/test/test_result_repository.dart';
import 'package:medijoddha/reusable/widgets/error_message.dart';
import 'package:medijoddha/reusable/widgets/main_loading.dart';
import 'package:medijoddha/view_models/profile/student_profile_view_model.dart';
import 'package:provider/provider.dart';

class TestResultSubmitViewModel extends ChangeNotifier{

  List<TestResultResponse> result = <TestResultResponse>[];
  UiStatus uiStatus = UiStatus.initial;
  String message = '';
  final _testResultRepository = TestResultRepository();
  int? testId;
  int totalQuestion = 0;
  int rightAnswer = 0;
  int wrongAnswer = 0;
  int totalAnswered = 0;
  dynamic negativeMarkPercentage = 0;
  int? timeDuration;

  Future<void> submitAnswerOnPressed(BuildContext context,) async{
    final navigator = Navigator.of(context);
    final goRouter = GoRouter.of(context);
    final studentProfileViewModel = Provider.of<StudentProfileViewModel>(context,listen: false);
    mainLoading(context);
    TestResultSubmitModel testResultSubmitModel = TestResultSubmitModel(
      testId: testId,
      userId: studentProfileViewModel.profile.first.user!.id,
      rightAnswer: rightAnswer,
      wrongAnswer: wrongAnswer,
      skipped: (totalQuestion - totalAnswered),
      marks: (rightAnswer - (wrongAnswer * negativeMarkPercentage)),
      timeDuration: timeDuration,
    );
    await _submitTestResult(testResultSubmitModel.toJson());
    navigator.pop();
    if(uiStatus == UiStatus.success){
      goRouter.goNamed(RouteConstants.examSuccessful);
    }else{
      errorMessage(message);
    }
  }

  Future<void> _submitTestResult(var data) async{
    try{
      uiStatus = UiStatus.loading;
      var response = await _testResultRepository.submitAnswer(data);
      message = response.message.toString();
      result.clear();
      result.add(response);
      uiStatus = UiStatus.success;
    }on Failure catch(error){
      uiStatus = UiStatus.error;
      message = error.message;
      debugPrint('Error on submit test result: $message');
    }catch(error){
      uiStatus = UiStatus.error;
      message = 'Something went wrong.Please try again later';
      debugPrint('Error on submit test result: $error');
    }
  }

  void checkAnswer({required String option, required String correctOption}){
    totalAnswered += 1;
    if(option == correctOption){
      rightAnswer+=1;
    }else{
      wrongAnswer+=1;
    }
  }

  void clear(){
    testId = 0;
    totalQuestion = 0;
    rightAnswer = 0;
    wrongAnswer = 0;
    totalAnswered = 0;
    negativeMarkPercentage = 0;
    timeDuration = 0;
  }

}