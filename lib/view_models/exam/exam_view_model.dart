import 'package:flutter/material.dart';

class ExamViewModel extends ChangeNotifier{

  bool isExamMode = true;
  bool showAnswer = true;
  bool showDescription = true;
  bool showOptions = true;
  String selectedItem = 'Exam';
  final questionNumber = TextEditingController();

  void changeShowAnswer(bool value){
    showAnswer = value;
    notifyListeners();
  }

  void changeShowDescription(bool value){
    showDescription = value;
    notifyListeners();
  }

  void changeShowOptions(bool value){
    showOptions = value;
    notifyListeners();
  }

  void selectItem(String value){
    selectedItem = value;
    if(value == 'Exam'){
      isExamMode = true;
    }else{
      isExamMode = false;
    }
    notifyListeners();
  }

  void clear(){
    isExamMode = true;
    showAnswer = true;
    showDescription = true;
    showOptions = true;
    selectedItem = 'Exam';
  }

}