import 'package:flutter/material.dart';
import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/model/double_clear_question/doubt_question_answer_model.dart';
import 'package:medijoddha/repository/doubt_clear_question/doubt_question_answer_repository.dart';

class DoubtQuestionAnswerViewModel extends ChangeNotifier{

  List<DoubtQuestionAnswerModel> answers = <DoubtQuestionAnswerModel>[];
  UiStatus uiStatus = UiStatus.initial;
  String message = '';
  final _doubtQuestionAnswerRepository = DoubtQuestionAnswerRepository();

  Future<void> fetchAnswer(int questionId) async{
    try{
      uiStatus = UiStatus.loading;
      notifyListeners();
      var response = await _doubtQuestionAnswerRepository.fetchAnswer(questionId);
      answers.add(response);
      uiStatus = UiStatus.success;
    }on Failure catch(error){
      uiStatus = UiStatus.error;
      message = error.message;
      debugPrint('Error on fetch doubt question answer: $message');
    }catch(error){
      uiStatus = UiStatus.error;
      message = 'Something went wrong.Please try again';
      debugPrint('Error on fetch doubt question answer: $error');
    }
    notifyListeners();
  }

  void clear(){
    uiStatus = UiStatus.initial;
    message = '';
    answers.clear();
  }
}