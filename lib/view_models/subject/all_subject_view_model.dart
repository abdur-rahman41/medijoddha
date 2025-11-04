import 'package:flutter/material.dart';
import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/model/subject/subject_model.dart';
import 'package:medijoddha/repository/subject/all_subject_repository.dart';

class AllSubjectViewModel extends ChangeNotifier{

  List<SubjectModel> subjects = <SubjectModel>[];
  Map<String,int> subjectMap = <String,int>{};
  Map<int,String> subjectIdMap = <int,String>{};
  UiStatus uiStatus = UiStatus.initial;
  String message = '';
  final _allSubjectRepository = AllSubjectRepository();
  int? courseId;

  Future<void> fetchAllSubjects() async{
    try{
      uiStatus = UiStatus.loading;
      notifyListeners();
      var response = await _allSubjectRepository.fetchAllSubjects(courseId!);
      subjects.clear();
      subjectMap.clear();
      subjectIdMap.clear();
      subjects.add(response);
      for(var element in response.subjects!){
        subjectMap[element.subjectName.toString()] = element.subjectId!;
        subjectIdMap[element.subjectId!] = element.subjectName.toString();
      }
      uiStatus = UiStatus.success;
    }on Failure catch(error){
      uiStatus = UiStatus.error;
      message = error.message;
      debugPrint("Error on fetch subjects: $message");
    }catch(error){
      uiStatus = UiStatus.error;
      message = 'Something went wrong.Please try again';
      debugPrint("Error on fetch all subjects: $error");
    }
    notifyListeners();
  }

  Future<void> fetchAllSubjectsWithoutCourse() async{
    try{
      uiStatus = UiStatus.loading;
      notifyListeners();
      var response = await _allSubjectRepository.fetchAllSubjectsWithoutCourseId();
      for(var element in response.subjects!){
        subjectMap[element.name.toString()] = element.id!;
        subjectIdMap[element.id!] = element.name.toString();
      }
      uiStatus = UiStatus.success;
    }on Failure catch(error){
      uiStatus = UiStatus.error;
      message = error.message;
      debugPrint("Error on fetch subjects: $message");
    }catch(error){
      uiStatus = UiStatus.error;
      message = 'Something went wrong.Please try again';
      debugPrint("Error on fetch all subjects: $error");
    }
    notifyListeners();
  }

  void clear(){
    uiStatus = UiStatus.initial;
    message = '';
    subjects.clear();
    subjectMap.clear();
    subjectIdMap.clear();
  }

}