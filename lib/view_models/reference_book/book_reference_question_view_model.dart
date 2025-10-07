import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/model/reference_book/book_reference_question_model.dart';
import 'package:medijoddha/repository/reference_book/book_reference_question_repository.dart';
import 'package:medijoddha/reusable/widgets/error_message.dart';
import 'package:medijoddha/reusable/widgets/main_loading.dart';

class BookReferenceQuestionViewModel extends ChangeNotifier{
  
  UiStatus uiStatus = UiStatus.initial;
  String message = '';
  int? topicId;
  Map<int,String> answeredQuestions = <int,String>{};
  List<BookReferenceQuestionModel> questions = <BookReferenceQuestionModel>[];
  final _bookReferenceQuestionRepository = BookReferenceQuestionRepository();

  Future<void> bookQuestionOnPressed(BuildContext context,int topicId,int bookId) async{
    final navigator = Navigator.of(context);
    final goRouter = GoRouter.of(context);
    mainLoading(context);
    await _fetchQuestions(topicId, bookId);
    navigator.pop();
    if(uiStatus == UiStatus.success){
      goRouter.pushNamed(RouteConstants.referenceBookExam);
    }else{
      errorMessage(message);
    }
  }

  Future<void> _fetchQuestions(int topicId, int bookId) async{
    try{
      uiStatus = UiStatus.loading;
      notifyListeners();
      var response = await _bookReferenceQuestionRepository.fetchQuestions(topicId, bookId);
      questions.clear();
      questions.add(response);
      uiStatus = UiStatus.success;
    }on Failure catch(error){
      uiStatus = UiStatus.error;
      message = error.message;
      debugPrint('Errro on fetch book questions: $message');
    }catch(error){
      uiStatus = UiStatus.error;
      message = 'Not Found';
      debugPrint('Errro on fetch book questions: $message');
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