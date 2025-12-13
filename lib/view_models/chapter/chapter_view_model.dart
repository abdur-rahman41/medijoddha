import 'package:flutter/material.dart';
import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/model/chapter/chapter_model.dart';
import 'package:medijoddha/repository/chapter/chapter_repository.dart';

class ChapterViewModel extends ChangeNotifier{

  List<ChapterModel> chapters = <ChapterModel>[];
  UiStatus uiStatus = UiStatus.initial;
  UiStatus moreStatus = UiStatus.initial;
  String message = '';
  final _chapterRepository = ChapterRepository();
  int? subjectId;
  String subjectName = '';
  int navigateIndex = 0;

  Future<void> fetchchapters() async{
    try{
      uiStatus = UiStatus.loading;
      notifyListeners();
      var response = await _chapterRepository.fetchChapters(1, subjectId!);
      chapters.add(response);
      uiStatus = UiStatus.success;
    }on Failure catch(error){
      uiStatus = UiStatus.error;
      message = error.message;
      debugPrint('Error on fetch chapter: $message');
    }catch(error){
      uiStatus = UiStatus.error;
      message = 'Something went wrong.Please try again.';
      debugPrint('Error on fetch chapter: $message');
    }
    notifyListeners();
  }

  ScrollController scrollController = ScrollController();

  void onMaxScroll(){
    if(scrollController.position.pixels == scrollController.position.maxScrollExtent){
      if(moreStatus != UiStatus.loading){
        _loadMoreChapter();
      }
    }
  }

  Future<void> _loadMoreChapter() async{
    if(chapters.first.pagination!.hasNext! == true){
      try{
        moreStatus = UiStatus.loading;
        notifyListeners();
        var response = await _chapterRepository.fetchChapters(chapters.first.pagination!.currentPage! + 1, subjectId!);
        for(var data in response.chapters!){
          chapters.first.chapters!.add(data);
        }
        chapters.first.pagination = response.pagination;
        moreStatus = UiStatus.success;
      }on Failure catch(error){
        moreStatus = UiStatus.error;
        debugPrint('Error on fetch chapter: $error');
      }catch(error){
        moreStatus = UiStatus.error;
        debugPrint('Error on fetch program: ${error.toString()}');
      }
      notifyListeners();
    }
  }

  void clear(){
    uiStatus = UiStatus.initial;
    moreStatus = UiStatus.initial;
    message = '';
    chapters.clear();
  }

}