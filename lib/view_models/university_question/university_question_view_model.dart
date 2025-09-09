import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/model/university_question/university_question_model.dart';
import 'package:medijoddha/repository/university_question/university_question_repository.dart';
import 'package:medijoddha/reusable/widgets/error_message.dart';
import 'package:medijoddha/reusable/widgets/main_loading.dart';

class UniversityQuestionViewModel extends ChangeNotifier{

  List<UniversityQuestionModel> questions = <UniversityQuestionModel>[];
  Map<int,String> answeredQuestions = <int,String>{};
  UiStatus uiStatus = UiStatus.initial;
  String message = '';
  final _universityQuestionRepository = UniversityQuestionRepository();

  Future<void> fetchUniversityOnPressed(BuildContext context,int universityId) async{
    final naigator = Navigator.of(context);
    final goRouter = GoRouter.of(context);
    mainLoading(context);
    await _fetchQuestions(universityId);
    naigator.pop();
    if(uiStatus == UiStatus.success){
      goRouter.pushNamed(RouteConstants.universityExam);
    }else{
      errorMessage(message);
    }
  }

  Future<void> _fetchQuestions(int universityId) async{
    try{
      uiStatus = UiStatus.loading;
      var response = await _universityQuestionRepository.fetchQuestions(universityId);
      questions.add(response);
      uiStatus = UiStatus.success;
    }on Failure catch(error){
      uiStatus = UiStatus.error;
      message = error.message;
      debugPrint('Error on fetch unviersity: $message');
    }catch(error){
      uiStatus = UiStatus.error;
      message = 'Something went wrong.Please try again';
      debugPrint('Error on fetch unviersity: $message');
    }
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