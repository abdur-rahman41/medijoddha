import 'package:flutter/material.dart';
import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/model/topics/topics_model.dart';
import 'package:medijoddha/repository/topics/topics_repository.dart';

class AllTopicsViewModel extends ChangeNotifier{

  List<TopicsModel> topics = <TopicsModel>[];
  Map<String,int> topicMap = <String,int>{};
  UiStatus uiStatus = UiStatus.initial;
  String message = '';
  final _topicsRepository = TopicsRepository();
  int? chapterId;
  String chapterName = '';

  Future<void> fetchTopics() async{
    try{
      uiStatus = UiStatus.loading;
      notifyListeners();
      var response = await _topicsRepository.fetchTopics(1);
      topics.clear();
      topics.add(response);
      for(var value in response.topics!){
        topicMap[value.name.toString()] = value.id!;
      }
      uiStatus = UiStatus.success;
    }on Failure catch(error){
      uiStatus = UiStatus.error;
      message = error.message;
      debugPrint('Error on fetch topics: $message');
    }catch(error){
      uiStatus = UiStatus.error;
      message = 'Something went wrong.Please try agian';
      debugPrint('Error on fetch topics: $message');
    }
    notifyListeners();
  }

  void clear(){
    uiStatus = UiStatus.initial;
    message = '';
    topics.clear();
    topicMap.clear();
  }

}