import 'package:flutter/material.dart';
import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/model/program/program_model.dart';
import 'package:medijoddha/repository/program/program_repository.dart';

class ProgramViewModel extends ChangeNotifier{

  List<ProgramModel> programs = <ProgramModel>[];
  UiStatus uiStatus = UiStatus.initial;
  String message = '';
  final _programRepository = ProgramRepository();

  Future<void> fetchPrograms() async{
    try{
      uiStatus = UiStatus.loading;
      notifyListeners();
      var response = await _programRepository.fetchProgram(1);
      message = 'Program fetch successful';
      programs.clear();
      programs.add(response);
      uiStatus = UiStatus.success;
    }on Failure catch(error){
      uiStatus = UiStatus.error;
      message = error.message;
      debugPrint('Error on fetch program: $message');
    }catch(error){
      uiStatus = UiStatus.error;
      message = error.toString();
      debugPrint('Error on fetch program: $message');
    }
    notifyListeners();
  }
}