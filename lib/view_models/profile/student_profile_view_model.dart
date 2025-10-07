import 'package:flutter/material.dart';
import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/model/profile/student_profile_model.dart';
import 'package:medijoddha/repository/profile/student_profile_repository.dart';

class StudentProfileViewModel extends ChangeNotifier{

  List<StudentProfileModel> profile = <StudentProfileModel>[];
  UiStatus uiStatus = UiStatus.initial;
  String message = '';
  final _studentProfileRepository = StudentProfileRepository();

  Future<void> fetchStudentProfile() async{
    try{
      uiStatus = UiStatus.loading;
      notifyListeners();
      var response = await _studentProfileRepository.fetchStudentProfile();
      profile.clear();
      profile.add(response);
      uiStatus = UiStatus.success;
    }on Failure catch(error){
      uiStatus = UiStatus.error;
      message = error.message;
      debugPrint('Error on fetch student profile: $message');
    }catch(error){
      uiStatus = UiStatus.error;
      message = 'Something went wrong.Please try again';
      debugPrint('Error on fetch student profile: $message');
    }
    notifyListeners();
  }
  
}