import 'package:flutter/material.dart';
import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/model/universitiy/university_model.dart';
import 'package:medijoddha/repository/university/university_repository.dart';

class UniversityViewModel extends ChangeNotifier{

  List<UniversityModel> universities = <UniversityModel>[];
  UiStatus uiStatus = UiStatus.initial;
  String message = '';
  final _universityRepository = UniversityRepository();

  Future<void> fetchUniversies() async{
    try{
      uiStatus = UiStatus.loading;
      notifyListeners();
      var response = await _universityRepository.fetchUniversies();
      universities.add(response);
      uiStatus = UiStatus.success;
    }on Failure catch(error){
      uiStatus = UiStatus.initial;
      message = error.message;
      debugPrint('Error on fetch university: $message');
    }catch(error){
      uiStatus = UiStatus.initial;
      message = 'Something went wrong.Please try again';
      debugPrint('Error on fetch university: $message');
    }
    notifyListeners();
  }


  void clear(){
    uiStatus = UiStatus.initial;
    message = '';
    universities.clear();
  }
}