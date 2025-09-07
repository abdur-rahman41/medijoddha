import 'package:flutter/material.dart';
import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/model/board/board_model.dart';
import 'package:medijoddha/repository/board/board_repository.dart';

class BoardViewModel extends ChangeNotifier{

  List<BoardModel> boards = <BoardModel>[];
  UiStatus uiStatus = UiStatus.initial;
  String message = '';
  final _boardRepository = BoardRepository();

  Future<void> fetchBoards() async{
    try{
      uiStatus = UiStatus.loading;
      notifyListeners();
      var response = await _boardRepository.fetchBoards();
      boards.add(response);
      uiStatus = UiStatus.success;
    }on Failure catch(error){
      uiStatus = UiStatus.error;
      message = error.message;
      debugPrint('Error on fetch boards: $message');
    }catch(error){
      uiStatus = UiStatus.error;
      message = 'Something went wrong.Please try again';
      debugPrint('Error on fetch boards: $message');
    }
    notifyListeners();
  }

  void clear(){
    uiStatus = UiStatus.initial;
    message = '';
    boards.clear();
  }

}