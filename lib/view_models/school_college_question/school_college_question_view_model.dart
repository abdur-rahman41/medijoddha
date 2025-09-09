import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/model/school_college_question/school_college_question_model.dart';
import 'package:medijoddha/repository/school_college_question/school_college_question_repository.dart';
import 'package:medijoddha/reusable/widgets/error_message.dart';
import 'package:medijoddha/reusable/widgets/main_loading.dart';

class SchoolCollegeQuestionViewModel extends ChangeNotifier{

  List<SchoolCollegeQuestionModel> questions = <SchoolCollegeQuestionModel>[];
  Map<int,String> answeredQuestions = <int,String>{};
  UiStatus uiStatus = UiStatus.initial;
  String message = '';
  final _schoolCollegeQuestionRepository = SchoolCollegeQuestionRepository();

  Future<void> fetchQuestionOnPressed(BuildContext context,int schoolCollegeId) async{
    final navigatior = Navigator.of(context);
    final goRouter = GoRouter.of(context);
    mainLoading(context);
    await _fetchQuestions(schoolCollegeId);
    navigatior.pop();
    if(uiStatus == UiStatus.success){
      goRouter.pushNamed(RouteConstants.schoolCollegeExam);
    }else{
      errorMessage(message);
    }
  }

  Future<void> _fetchQuestions(int schoolCollegeId) async{
    try{
      uiStatus = UiStatus.loading;
      var response = await _schoolCollegeQuestionRepository.fetchQuestions(schoolCollegeId);
      questions.add(response);
      uiStatus = UiStatus.success;
    }on Failure catch(error){
      uiStatus = UiStatus.error;
      message = error.message;
      debugPrint('Error on fetch school college questions: $message');
    }catch(error){
      uiStatus = UiStatus.error;
      message = 'Somwthing went wrong.Please try again';
      debugPrint('Error on fetch school college questions: ${error.toString()}');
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