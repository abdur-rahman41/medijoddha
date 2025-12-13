import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/model/test/test_model.dart';
import 'package:medijoddha/model/test/test_result_submit_model.dart';
import 'package:medijoddha/repository/test/test_result_repository.dart';
import 'package:medijoddha/reusable/widgets/main_loading.dart';
import 'package:medijoddha/view_models/profile/student_profile_view_model.dart';
import 'package:provider/provider.dart';

class TestResultSubmitViewModel extends ChangeNotifier{

  List<TestResultResponse> result = <TestResultResponse>[];
  List<TestQuestions> questions = <TestQuestions>[];
  Map<int,String> answeredQuestions = <int,String>{};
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
      goRouter.pushNamed(RouteConstants.examSuccessful);
    }else{
      goRouter.pushNamed(RouteConstants.examSuccessful);
      //errorMessage(message);//need to be changed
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

  void checkAnswer({required int questionId, required String slNo, required String correctOption}){
    totalAnswered += 1;
    if(slNo == correctOption){
      rightAnswer+=1;
    }else{
      wrongAnswer+=1;
    }
    answeredQuestions[questionId] = slNo;
  }


  Future<void> convertQuestion(List originalQuestion) async{
    questions.clear();
    for(var value in originalQuestion){
      questions.add(
        TestQuestions(
          id: value.id,
          question: value.question,
          answer: value.answer,
          des: value.des,
          image: value.image,
          questionImage: value.questionImage,
          answerImage: value.answerImage,
          desImage: value.desImage,
          option1: value.option1,
          option2: value.option2,
          option3: value.option3,
          option4: value.option4,
          option5: value.option5,
          option1Image: value.option1Image,
          option2Image: value.option2Image,
          option3Image: value.option3Image,
          option4Image: value.option4Image,
          option5Image: value.option5Image,
        )
      );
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
    result.clear();
    questions.clear();
    answeredQuestions.clear();
  }

}