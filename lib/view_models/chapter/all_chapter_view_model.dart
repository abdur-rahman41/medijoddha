import 'package:flutter/material.dart';
import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/model/chapter/chapter_model.dart';
import 'package:medijoddha/repository/chapter/all_chapter_repository.dart';

class AllChapterViewModel extends ChangeNotifier{

  List<ChapterModel> chapters = <ChapterModel>[];
  Map<String,int> chapterMap = <String,int>{};
  Map<int,String> chapterIdMap = <int,String>{};
  UiStatus uiStatus = UiStatus.initial;
  String message = '';
  final _allChapterRepository = AllChapterRepository();
  int? subjectId;

  Future<void> fetchAllchapters() async{
    try{
      uiStatus = UiStatus.loading;
      notifyListeners();
      var response = await _allChapterRepository.fetchAllChapters(subjectId!);
      chapters.clear();
      chapters.add(response);
      for(var element in response.chapters!){
        chapterMap[element.name.toString()] = element.id!;
        chapterIdMap[element.id!] = element.name.toString();
      }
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

  Future<void> fetchAllchaptersWithoutSubjectId() async{
    try{
      uiStatus = UiStatus.loading;
      notifyListeners();
      var response = await _allChapterRepository.fetchAllChaptersWithoutSubjectId();
      chapters.clear();
      chapters.add(response);
      for(var element in response.chapters!){
        chapterMap[element.name.toString()] = element.id!;
        chapterIdMap[element.id!] = element.name.toString();
      }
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

  void clear(){
    uiStatus = UiStatus.initial;
    message = '';
    chapters.clear();
    chapterMap.clear();
    chapterIdMap.clear();
  }

}