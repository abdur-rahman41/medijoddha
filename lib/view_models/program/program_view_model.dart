import 'package:flutter/material.dart';
import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/model/program/program_model.dart';
import 'package:medijoddha/repository/program/program_repository.dart';

class ProgramViewModel extends ChangeNotifier{

  List<ProgramModel> programs = <ProgramModel>[];
  Map<String,int> programMap = <String,int>{};
  UiStatus uiStatus = UiStatus.initial;
  UiStatus moreStatus = UiStatus.initial;
  String message = 'Error';
  final _programRepository = ProgramRepository();

  Future<void> fetchPrograms() async{
    try{
      uiStatus = UiStatus.loading;
      notifyListeners();
      var response = await _programRepository.fetchProgram(1);
      message = 'Program fetch successful';
      programs.clear();
      programs.add(response);
      for(var element in response.programs!){
        programMap[element.name.toString()] = element.id!;
      }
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

  ScrollController scrollController = ScrollController();

  void onMaxScroll(){
    if(scrollController.position.pixels == scrollController.position.maxScrollExtent){
      _loadMoreProgram();
    }
  }

  Future<void> _loadMoreProgram() async{
    if(programs.first.pagination!.hasNext! == true){
      try{
        moreStatus = UiStatus.loading;
        notifyListeners();
        var response = await _programRepository.fetchProgram(programs.first.pagination!.currentPage! + 1);
        for(var data in response.programs!){
          programs.first.programs!.add(data);
          programMap[data.name.toString()] = data.id!;
        }
        programs.first.pagination = response.pagination;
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

}

