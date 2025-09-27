import 'package:flutter/material.dart';
import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/model/flashcard/flash_card_question_model.dart';
import 'package:medijoddha/repository/flashcard/flash_card_question_repository.dart';

class FlashCardQuestionViewModel extends ChangeNotifier{

  List<FlashCardQuestionModel> questions = <FlashCardQuestionModel>[];
  UiStatus uiStatus = UiStatus.initial;
  String message = '';
  final _flashCardQuestionRepository = FlashCardQuestionRepository();
  int? courseId;
  int? subjectId;
  int? chapterId;
  int? topicId;

  Future<void> fetchFlashCardQuestions(int subjectId, int courseId, int topicId) async{
    try{
      uiStatus = UiStatus.loading;
      notifyListeners();
      var response = await _flashCardQuestionRepository.fetchFlashCardQuestions(subjectId, courseId, topicId);
      questions.add(response);
      uiStatus = UiStatus.success;
    }on Failure catch(error){
      uiStatus = UiStatus.error;
      message = error.message;
      debugPrint('Error on fetch flash card question: $message');
    }catch(error){
      uiStatus = UiStatus.error;
      message = 'Something went wrong.Please try again';
      debugPrint('Error on fetch flash card question: $error');
    }
    notifyListeners();
  }

  void clear(){
    questions.clear();
    message = '';
    uiStatus = UiStatus.initial;
    courseId = 0;
    subjectId = 0;
    chapterId = 0;
    topicId = 0;
  }

}