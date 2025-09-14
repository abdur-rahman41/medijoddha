import 'package:flutter/material.dart';
import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/model/double_clear_question/doubt_clear_question_model.dart';
import 'package:medijoddha/repository/doubt_clear_question/doubt_question_repository.dart';

class DoubtQuestionViewModel extends ChangeNotifier{

  List<DoubtQuestionModel> doubtQuestions = <DoubtQuestionModel>[];
  UiStatus uiStatus = UiStatus.initial;
  UiStatus moreStatus = UiStatus.initial;
  String message = '';
  int? questionIndex;
  final _doubtQuestionRepository = DoubtQuestionRepository();

  Future<void> fetchDoubtQuestion() async{
    try{
      uiStatus = UiStatus.loading;
      notifyListeners();
      var response = await _doubtQuestionRepository.fetchDoubtQuestion(1);
      doubtQuestions.add(response);
      uiStatus = UiStatus.success;
    }on Failure catch(error){
      uiStatus = UiStatus.error;
      message = error.message;
      debugPrint('Error on fetch doubt question: $message');
    }catch(error){
      uiStatus = UiStatus.error;
      message = 'Something went wrong.Please try again';
      debugPrint('Error on fetch doubt question: $message');
    }
    notifyListeners();
  }

  ScrollController scrollController = ScrollController();

  void onMaxScroll(){
    if(scrollController.position.pixels == scrollController.position.maxScrollExtent){
      _loadMoreDoubtQuestion();
    }
  }

  Future<void> _loadMoreDoubtQuestion() async{
    if(doubtQuestions.first.pagination!.hasNext! == true){
      try{
        moreStatus = UiStatus.loading;
        notifyListeners();
        var response = await _doubtQuestionRepository.fetchDoubtQuestion(doubtQuestions.first.pagination!.currentPage! + 1);
        for(var data in response.questions!){
          doubtQuestions.first.questions!.add(data);
        }
        doubtQuestions.first.pagination = response.pagination;
        moreStatus = UiStatus.success;
      }on Failure catch(error){
        moreStatus = UiStatus.error;
        debugPrint('Error on fetch doubt question: $error');
      }catch(error){
        moreStatus = UiStatus.error;
        debugPrint('Error on fetch doubt question: ${error.toString()}');
      }
      notifyListeners();
    }
  }

  void clear(){
    doubtQuestions.clear();
    uiStatus = UiStatus.initial;
    moreStatus = UiStatus.initial;
    message = '';
  }

}