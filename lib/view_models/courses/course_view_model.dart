import 'package:flutter/material.dart';
import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/model/courses/course_model.dart';
import 'package:medijoddha/repository/courses/course_repository.dart';

class CourseViewModel extends ChangeNotifier{

  List<CourseModel> courses = <CourseModel>[];
  UiStatus uiStatus = UiStatus.initial;
  UiStatus moreStatus = UiStatus.initial;
  String message = '';
  final _courseRepository = CourseRepository();
  int? programId;
  String programName = '';

  Future<void> fetchCourses() async{
    try{
      uiStatus = UiStatus.loading;
      notifyListeners();
      var response = await _courseRepository.fetchCourses(1, programId!);
      courses.clear();
      courses.add(response);
      uiStatus = UiStatus.success;
    }on Failure catch(error){
      uiStatus = UiStatus.error;
      message = error.message;
      debugPrint('Error on fetch courses: $message');
    }catch(error){
      uiStatus = UiStatus.error;
      message = error.toString();
      debugPrint('Error on fetch courses: $message');
    }
    notifyListeners();
  }

  ScrollController scrollController = ScrollController();

  void onMaxScroll(){
    if(scrollController.position.pixels == scrollController.position.maxScrollExtent){
      _loadMoreCourses();
    }
  }

  Future<void> _loadMoreCourses() async{
    if(courses.first.pagination!.hasNext! == true){
      try{
        moreStatus = UiStatus.loading;
        notifyListeners();
        var response = await _courseRepository.fetchCourses(courses.first.pagination!.currentPage! + 1, programId!);
        for(var data in response.courses!){
          courses.first.courses!.add(data);
        }
        courses.first.pagination = response.pagination;
        moreStatus = UiStatus.success;
      }on Failure catch(error){
        moreStatus = UiStatus.error;
        debugPrint('Error on fetch program: $error');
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
    courses.clear();
  }

}