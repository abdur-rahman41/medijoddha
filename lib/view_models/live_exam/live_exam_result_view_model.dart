import 'package:flutter/material.dart';
import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/model/live_exam/live_exam_result_model.dart';
import 'package:medijoddha/repository/live_exam/live_exam_result_repository.dart';

class LiveExamResultViewModel extends ChangeNotifier{

  List<LiveExamResultModel> result = <LiveExamResultModel>[];
  UiStatus uiStatus = UiStatus.initial;
  String message = '';
  final _liveExamResultRepository = LiveExamResultRepository();

  Future<void> fetchResult() async{
    try{
      uiStatus = UiStatus.loading;
      var response = await _liveExamResultRepository.fetchResult(1);
      result.add(response);
      uiStatus = UiStatus.success;
    }on Failure catch(error){
      uiStatus = UiStatus.error;
      message = error.message;
      debugPrint('Error on fetch exam result: $message');
    }catch(error){
      uiStatus = UiStatus.error;
      message = 'Something went wrong.Please try again';
      debugPrint('Error on fetch exam result: $error');
    }
    notifyListeners();
  }

  void clear(){
    uiStatus = UiStatus.initial;
    message = '';
    result.clear();
  }
}