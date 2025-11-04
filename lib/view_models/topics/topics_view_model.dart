import 'package:flutter/material.dart';
import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/model/topics/topics_model.dart';
import 'package:medijoddha/repository/topics/topics_repository.dart';

class TopicsViewModel extends ChangeNotifier{

  List<TopicsModel> topics = <TopicsModel>[];
  UiStatus uiStatus = UiStatus.initial;
  UiStatus moreStatus = UiStatus.initial;
  String message = '';
  final _topicsRepository = TopicsRepository();
  int? chapterId;
  int? subjectId;
  String chapterName = '';

  Future<void> fetchTopics() async{
    try{
      uiStatus = UiStatus.loading;
      notifyListeners();
      var response = await _topicsRepository.fetchTopics(1,chapterId!);
      topics.add(response);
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

  ScrollController scrollController = ScrollController();

  void onMaxScroll(){
    if(scrollController.position.pixels == scrollController.position.maxScrollExtent){
      _loadMoreSubjects();
    }
  }

  Future<void> _loadMoreSubjects() async{
    if(topics.first.pagination!.hasNext! == true){
      try{
        moreStatus = UiStatus.loading;
        notifyListeners();
        var response = await _topicsRepository.fetchTopics(topics.first.pagination!.currentPage! + 1,chapterId!);
        for(var data in response.topics!){
          topics.first.topics!.add(data);
        }
        topics.first.pagination = response.pagination;
        moreStatus = UiStatus.success;
      }on Failure catch(error){
        moreStatus = UiStatus.error;
        debugPrint('Error on fetch subjects: $error');
      }catch(error){
        moreStatus = UiStatus.error;
        debugPrint('Error on fetch subjects: ${error.toString()}');
      }
      notifyListeners();
    }
  }

  void clear(){
    uiStatus = UiStatus.initial;
    moreStatus = UiStatus.initial;
    message = '';
    topics.clear();
  }

}