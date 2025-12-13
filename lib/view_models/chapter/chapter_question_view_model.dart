import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/model/chapter/chapter_question_model.dart';
import 'package:medijoddha/repository/chapter/chapter_question_repository.dart';
import 'package:medijoddha/reusable/widgets/error_message.dart';
import 'package:medijoddha/reusable/widgets/main_loading.dart';
import 'package:medijoddha/view_models/test/test_result_submit_view_model.dart';
import 'package:provider/provider.dart';

class ChapterQuestionViewModel extends ChangeNotifier{

  List<ChapterQuestionModel> questions = <ChapterQuestionModel>[];
  Map<int,String> answeredQuestions = <int,String>{};
  UiStatus uiStatus = UiStatus.initial;
  String message = '';
  final _chapterQuestionRepository = ChapterQuestionRepository();
  int? subjectId;
  int? chapterId;

  Future<void> fetchQuestionsOnPressed(BuildContext context) async{
    final navigator = Navigator.of(context);
    final goRouter = GoRouter.of(context);
    final testResultSubmitViewModel = Provider.of<TestResultSubmitViewModel>(context,listen: false);
    mainLoading(context);
    await _fetchQuestions();
    navigator.pop();
    if(uiStatus == UiStatus.success && questions.isNotEmpty && questions.first.questions!.isNotEmpty){
      testResultSubmitViewModel.testId = questions.first.questions!.first.id;
      testResultSubmitViewModel.timeDuration = questions.first.questions!.length * 40; // need to be changed
      testResultSubmitViewModel.totalQuestion = questions.first.questions!.length;
      testResultSubmitViewModel.negativeMarkPercentage = double.parse("0.25"); //need to be changed
      await testResultSubmitViewModel.convertQuestion(questions.first.questions!);
      goRouter.pushNamed(RouteConstants.practiceExam);
    }else if(uiStatus == UiStatus.success && questions.first.questions!.isEmpty){
      errorMessage('No Exam Found');
    }else{
      errorMessage(message);
    }
  }

  Future<void> _fetchQuestions() async{
    try{
      uiStatus = UiStatus.loading;
      var response = await _chapterQuestionRepository.fetchQuestions(subjectId!, chapterId!);
      questions.add(response);
      uiStatus = UiStatus.success;
    }on Failure catch(error){
      uiStatus = UiStatus.error;
      message = error.message;
      debugPrint('Error on fetch chapter question: $message');
    }catch(error){
      uiStatus = UiStatus.error;
      message = 'Exam not found';
      debugPrint('Error on fetch chapter question: ${error.toString()}');
    }
  }

  void answer(int questionId,String slNo){
    answeredQuestions[questionId] = slNo;
    notifyListeners();
  }

  Future<void> convertQuestions(BuildContext context) async{

  }
  
  void clear(){
    uiStatus = UiStatus.initial;
    message = '';
    questions.clear();
    answeredQuestions.clear();
  }

}