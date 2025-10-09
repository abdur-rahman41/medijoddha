import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/model/test/test_result_submit_model.dart';
import 'package:medijoddha/repository/test/test_result_repository.dart';
import 'package:medijoddha/reusable/widgets/error_message.dart';
import 'package:medijoddha/reusable/widgets/main_loading.dart';

class TestResultSubmitViewModel extends ChangeNotifier{

  List<TestResultResponse> result = <TestResultResponse>[];
  UiStatus uiStatus = UiStatus.initial;
  String message = '';
  final _testResultRepository = TestResultRepository();
  int? userId;
  int? testId;
  int rightAnswer = 0;
  int wrongAnswer = 0;
  int skipped = 0;
  double marks = 0;
  int? timeDuration;

  Future<void> submitAnswerOnPressed(BuildContext context,) async{
    final navigator = Navigator.of(context);
    final goRouter = GoRouter.of(context);
    mainLoading(context);
    TestResultSubmitModel testResultSubmitModel = TestResultSubmitModel(
      testId: testId,
      userId: userId,
      rightAnswer: rightAnswer,
      wrongAnswer: wrongAnswer,
      skipped: skipped,
      marks: marks,
      timeDuration: timeDuration,
    );
    await _submitresult(testResultSubmitModel.toJson());
    navigator.pop();
    if(uiStatus == UiStatus.success){
      goRouter.pushNamed(RouteConstants.examSuccessful);
    }else{
      errorMessage(message);
    }
  }

  Future<void> _submitresult(var data) async{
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

  void clear(){
    userId = 0;
    testId = 0;
    rightAnswer = 0;
    wrongAnswer = 0;
    skipped = 0;
    marks = 0;
    timeDuration = 0;
  }

}