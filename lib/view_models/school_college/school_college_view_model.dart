import 'package:flutter/material.dart';
import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/model/school_college/school_college_model.dart';
import 'package:medijoddha/repository/school_college/school_college_repository.dart';

class SchoolCollegeViewModel extends ChangeNotifier{

  List<SchoolCollegeModel> schoolAndColleges = <SchoolCollegeModel>[];
  UiStatus uiStatus = UiStatus.initial;
  String message = '';
  final _schoolCollegeRepository =  SchoolCollegeRepository();

  Future<void> fetchSchoolCollege() async{
    try{
      uiStatus = UiStatus.loading;
      notifyListeners();
      var response = await _schoolCollegeRepository.fetchSchoolCollege();
      schoolAndColleges.add(response);
      uiStatus = UiStatus.success;
    }on Failure catch(error){
      uiStatus = UiStatus.error;
      message = error.message;
      debugPrint('Error on fetch school and college: $message');
    }catch(error){
      uiStatus = UiStatus.error;
      message = 'Something went wrong.Please try again';
      debugPrint('Error on fetch school and college: $message');
    }
    notifyListeners();
  }

  void clear(){
    uiStatus = UiStatus.initial;
    message = '';
    schoolAndColleges.clear();
  }
}