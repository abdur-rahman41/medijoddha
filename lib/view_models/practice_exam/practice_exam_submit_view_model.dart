import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/model/practice_exam/practice_exam_submit_model.dart';
import 'package:medijoddha/model/test/test_model.dart';
import 'package:medijoddha/repository/practice_exam/practice_exam_submit_repository.dart';
import 'package:medijoddha/reusable/widgets/error_message.dart';
import 'package:medijoddha/reusable/widgets/main_loading.dart';

class PracticeExamSubmitViewModel extends ChangeNotifier{

  List<PracticeExamSubmitResponse> result = <PracticeExamSubmitResponse>[];
  List<TestQuestions> questions = <TestQuestions>[];
  List<QuestionAnswers> answerDetails = <QuestionAnswers>[];
  PracticeExamSubmitId? practiceExamSubmitId;
  Map<int,String> answeredQuestions = <int,String>{};
  UiStatus uiStatus = UiStatus.initial;
  String message = '';
  final _practiceExamSubmitRepository = PracticeExamSubmitRepository();
  //int? testId;
  int totalQuestion = 0;
  int rightAnswer = 0;
  int wrongAnswer = 0;
  int totalAnswered = 0;
  dynamic negativeMarkPercentage = 0.5;
  int timeDuration = 0;

  Future<void> submitAnswerOnPressed(BuildContext context) async{
    final navigator = Navigator.of(context);
    final goRouter = GoRouter.of(context);
    mainLoading(context);
    PracticeExamSubmitModel practiceExamSubmitModel = PracticeExamSubmitModel(
      userId: practiceExamSubmitId!.userId,
      subjectId: practiceExamSubmitId!.subjectId,
      chapterId: practiceExamSubmitId!.chapterId,
      topicId: practiceExamSubmitId!.topicId,
      isBoard: practiceExamSubmitId!.isBoard,
      totalTimeTaken: practiceExamSubmitId!.totalTimeTaken,
      questionAnswers: answerDetails,
    );
    await _submitTestResult(practiceExamSubmitModel.toJson());
    navigator.pop();
    if(uiStatus == UiStatus.success){
      log(practiceExamSubmitModel.toJson().toString());
      goRouter.pushNamed(RouteConstants.practiceExamSuccess);
    }else{
      //goRouter.pushNamed(RouteConstants.examSuccessful);
      errorMessage(message);//need to be changed
    }
  }

  Future<void> _submitTestResult(var data) async{
    try{
      uiStatus = UiStatus.loading;
      var response = await _practiceExamSubmitRepository.submitPracticeExam(data);
      message = response.message.toString();
      result.clear();
      result.add(response);
      uiStatus = UiStatus.success;
    }on Failure catch(error){
      uiStatus = UiStatus.error;
      message = error.message;
      debugPrint('Error on submit practice test result: $message');
    }catch(error){
      uiStatus = UiStatus.error;
      message = 'Something went wrong.Please try again later';
      debugPrint('Error on submit practice test result: $error');
    }
  }

  void checkAnswer({required int questionId, required String userAnswer, required String correctOption}){
    totalAnswered += 1;
    if(userAnswer == correctOption){
      rightAnswer+=1;
    }else{
      wrongAnswer+=1;
    }
    answeredQuestions[questionId] = userAnswer;
    answerDetails.add(
      QuestionAnswers(
        questionId: questionId,
        userAnswer: userAnswer,
        correctAnswer: correctOption,
        isCorrect: userAnswer == correctOption,
      )
    );
  }

  Future<void> insertId({required int userId, required int subjectId, required int chapterId, required bool isBoard, required int? topicId, required int totalTimeTaken}) async{
    practiceExamSubmitId = PracticeExamSubmitId(
      userId: userId,
      subjectId: subjectId,
      chapterId: chapterId,
      isBoard: isBoard,
      topicId: topicId,
      totalTimeTaken: totalTimeTaken,
    );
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
          image: null,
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
    //testId = 0;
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