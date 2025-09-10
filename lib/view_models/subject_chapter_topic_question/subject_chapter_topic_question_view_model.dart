import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/model/subject_chapter_topic_question/subject_chapter_topic_question_model.dart';
import 'package:medijoddha/repository/subject_chapter_topic_question/subject_chapter_topic_question_repository.dart';
import 'package:medijoddha/reusable/widgets/error_message.dart';
import 'package:medijoddha/reusable/widgets/main_loading.dart';

class SubjectChapterTopicQuestionViewModel extends ChangeNotifier{

  List<SubjectChapterTopicQuestionModel> questions = <SubjectChapterTopicQuestionModel>[];
  Map<int,String> answeredQuestions = <int,String>{};
  UiStatus uiStatus = UiStatus.initial;
  String message = '';
  final _subjectChapterTopicQuestionRepository = SubjectChapterTopicQuestionRepository();
  int? subjectId;
  int? chapterId;
  int? topicId;

  Future<void> fetchQuestionsOnPressed(BuildContext context) async{
    final navigator = Navigator.of(context);
    final goRouter = GoRouter.of(context);
    mainLoading(context);
    await _fetchQuestions();
    navigator.pop();
    if(uiStatus == UiStatus.success){
      goRouter.pushNamed(RouteConstants.subjectChapterTopicExam);
    }else{
      errorMessage(message);
    }
  }

  Future<void> _fetchQuestions() async{
    try{
      uiStatus = UiStatus.loading;
      var response = await _subjectChapterTopicQuestionRepository.fetchQuestions(subjectId!, chapterId!, topicId!);
      questions.add(response);
      uiStatus = UiStatus.success;
    }on Failure catch(error){
      uiStatus = UiStatus.error;
      message = error.message;
      debugPrint('Error on fetch chapter question: $message');
    }catch(error){
      uiStatus = UiStatus.error;
      message = 'Something went wrong.Please try again';
      debugPrint('Error on fetch chapter question: ${error.toString()}');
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