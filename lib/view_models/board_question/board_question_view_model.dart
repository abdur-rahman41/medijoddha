import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/model/board_question/board_question_model.dart';
import 'package:medijoddha/repository/board_question/board_question_repository.dart';
import 'package:medijoddha/reusable/widgets/error_message.dart';
import 'package:medijoddha/reusable/widgets/main_loading.dart';

class BoardQuestionViewModel extends ChangeNotifier{

  List<BoardQuestionModel> questions = <BoardQuestionModel>[];
  Map<int,String> answeredQuestions = <int,String>{};
  UiStatus uiStatus = UiStatus.initial;
  String message = '';
  final _boardQuestionRepository = BoardQuestionRepository();

  Future<void> fetchQuestionsOnPressed(BuildContext context,String url) async{
    final naigator = Navigator.of(context);
    final goRouter = GoRouter.of(context);
    mainLoading(context);
    await _fetchQuestions(url);
    naigator.pop();
    if(uiStatus == UiStatus.success){
      goRouter.pushNamed(RouteConstants.boardExamPage);
    }else{
      errorMessage(message);
    }
  }

  Future<void> _fetchQuestions(String url) async{
    try{
      uiStatus = UiStatus.loading;
      notifyListeners();
      var response = await _boardQuestionRepository.fetchQuestion(url);
      questions.add(response);
      uiStatus = UiStatus.success;
    }on Failure catch(error){
      uiStatus = UiStatus.error;
      message = error.message;
      debugPrint('Error on fetch questions: $message');
    }catch(error){
      uiStatus = UiStatus.error;
      message = 'Something went wrong.Please try again';
      debugPrint('Error on fetch questions: $message');
    }
    notifyListeners();
  }

  void answer(int questionId,String answer){
    answeredQuestions[questionId] = answer;
    notifyListeners();
  }

  void clear(){
    uiStatus = UiStatus.initial;
    message = '';
    questions.clear();
    answeredQuestions.clear();
  }

}