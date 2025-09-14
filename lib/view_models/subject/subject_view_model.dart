import 'package:flutter/material.dart';
import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/model/subject/subject_model.dart';
import 'package:medijoddha/repository/subject/subject_repository.dart';

class SubjectViewModel extends ChangeNotifier{

  List<SubjectModel> subjects = <SubjectModel>[];
  Map<String,int> subjectMap = <String,int>{};
  UiStatus uiStatus = UiStatus.initial;
  UiStatus moreStatus = UiStatus.initial;
  String message = '';
  final _subjectRepository = SubjectRepository();
  int? courseId;
  String courseName = '';

  Future<void> fetchSubjects() async{
    try{
      uiStatus = UiStatus.loading;
      notifyListeners();
      var response = await _subjectRepository.fetchSubjects(courseId!);
      subjects.clear();
      subjects.add(response);
      for(var element in response.subjects!){
        subjectMap[element.subjectName.toString()] = element.subjectId!;
      }
      uiStatus = UiStatus.success;
    }on Failure catch(error){
      uiStatus = UiStatus.error;
      message = error.message;
      debugPrint("Error on fetch subjects: $message");
    }catch(error){
      uiStatus = UiStatus.error;
      message = 'Something went wrong.Please try again';
      debugPrint("Error on fetch subjects: $message");
    }
    notifyListeners();
  }

  // ScrollController scrollController = ScrollController();

  // void onMaxScroll(){
  //   if(scrollController.position.pixels == scrollController.position.maxScrollExtent){
  //     _loadMoreSubjects();
  //   }
  // }

  // Future<void> _loadMoreSubjects() async{
  //   if(subjects.first.pagination!.hasNext! == true){
  //     try{
  //       moreStatus = UiStatus.loading;
  //       notifyListeners();
  //       var response = await _subjectRepository.fetchSubjects(subjects.first.pagination!.currentPage! + 1);
  //       for(var data in response.subjects!){
  //         subjects.first.subjects!.add(data);
  //       }
  //       subjects.first.pagination = response.pagination;
  //       moreStatus = UiStatus.success;
  //     }on Failure catch(error){
  //       moreStatus = UiStatus.error;
  //       debugPrint('Error on fetch subjects: $error');
  //     }catch(error){
  //       moreStatus = UiStatus.error;
  //       debugPrint('Error on fetch subjects: ${error.toString()}');
  //     }
  //     notifyListeners();
  //   }
  // }

  void clear(){
    uiStatus = UiStatus.initial;
    moreStatus = UiStatus.initial;
    message = '';
    subjects.clear();
  }

}