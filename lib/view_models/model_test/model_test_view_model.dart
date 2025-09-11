import 'package:flutter/material.dart';
import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/model/model_test/model_tests_model.dart';
import 'package:medijoddha/repository/model_test/model_tests_repository.dart';

class ModelTestViewModel extends ChangeNotifier{

  List<ModelTestsModel> modelTests = <ModelTestsModel>[];
  UiStatus uiStatus = UiStatus.initial;
  UiStatus moreStatus = UiStatus.initial;
  String message = '';
  final _modelTestsRepository =  ModelTestsRepository();

  Future<void> fetchModelTests() async{
    try{
      uiStatus = UiStatus.loading;
      notifyListeners();
      var response = await _modelTestsRepository.fetchModelTests(1);
      modelTests.add(response);
      uiStatus = UiStatus.success;
    }on Failure catch(error){
      uiStatus = UiStatus.loading;
      message = error.message;
      debugPrint('Error on fetch model tests: $message');
    }catch(error){
      uiStatus = UiStatus.loading;
      message = 'Something went wrong.Please try again';
      debugPrint('Error on fetch model tests: $message');
    }
    notifyListeners();
  }

  ScrollController scrollController = ScrollController();

  void onMaxScroll(){
    if(scrollController.position.pixels == scrollController.position.maxScrollExtent){
      _loadMoreModelTest();
    }
  }

  Future<void> _loadMoreModelTest() async{
    if(modelTests.first.pagination!.hasNext! == true){
      try{
        moreStatus = UiStatus.loading;
        notifyListeners();
        var response = await _modelTestsRepository.fetchModelTests(modelTests.first.pagination!.currentPage! + 1);
        for(var data in response.modelTests!){
          modelTests.first.modelTests!.add(data);
        }
        modelTests.first.pagination = response.pagination;
        moreStatus = UiStatus.success;
      }on Failure catch(error){
        moreStatus = UiStatus.error;
        debugPrint('Error on fetch model test: $error');
      }catch(error){
        moreStatus = UiStatus.error;
        debugPrint('Error on fetch model test: ${error.toString()}');
      }
      notifyListeners();
    }
  }

  void clear(){
    uiStatus = UiStatus.initial;
    moreStatus = UiStatus.initial;
    message = '';
    modelTests.clear();
  }

}