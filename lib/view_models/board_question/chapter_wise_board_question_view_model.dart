import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/model/board_question/chapter_wise_board_question_model.dart';
import 'package:medijoddha/repository/board_question/chapter_wise_board_question_repository.dart';
import 'package:medijoddha/reusable/widgets/error_message.dart';
import 'package:medijoddha/reusable/widgets/main_loading.dart';

class ChapterWiseBoardQuestionViewModel extends ChangeNotifier{

  List<ChapterWiseBoardQuestionModel> questions = <ChapterWiseBoardQuestionModel>[];
  Map<int,String> answeredQuestions = <int,String>{};
  UiStatus uiStatus = UiStatus.initial;
  String message = '';
  int? chapterId;
  int? subjectId;
  final _chapterWiseBoardQuestionRepository = ChapterWiseBoardQuestionRepository();
  
  Future<void> fetchQuestionOnPressed(BuildContext context) async{
    final navigator = Navigator.of(context);
    final goRouter = GoRouter.of(context);
    mainLoading(context);
    await _fetchQuestion();
    navigator.pop();
    if(uiStatus == UiStatus.success){
      goRouter.pushNamed(RouteConstants.chapterWiseBoardExam);
    }else{
      errorMessage(message);
    }
  }

  Future<void> _fetchQuestion() async{
    try{
      uiStatus = UiStatus.loading;
      //var response = await _chapterWiseBoardQuestionRepository.fetchQuestions(subjectId!, chapterId!);
      var response = await _chapterWiseBoardQuestionRepository.fetchQuestions(1, 1);
      questions.clear();
      questions.add(response);
      uiStatus = UiStatus.success;
    }on Failure catch(error){
      uiStatus = UiStatus.error;
      message = error.message;
      debugPrint('Error on fetch board question: $message');
    }catch(error){
      uiStatus = UiStatus.error;
      message = error.toString();
      debugPrint('Error on fetch board question: $error');
    }
  }

  void answer(int questionId,String answer){
    answeredQuestions[questionId] = answer;
    notifyListeners();
  }

  void clear(){
    questions.clear();
    answeredQuestions.clear();
    uiStatus = UiStatus.initial;
    message = '';
  }

}