import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/model/flashcard/flash_card_question_model.dart';
import 'package:medijoddha/repository/flashcard/flash_card_question_repository.dart';
import 'package:medijoddha/reusable/widgets/error_message.dart';
import 'package:medijoddha/reusable/widgets/main_loading.dart';

class FlashCardQuestionViewModel extends ChangeNotifier{

  List<FlashCardQuestionModel> questions = <FlashCardQuestionModel>[];
  UiStatus uiStatus = UiStatus.initial;
  String message = '';
  final _flashCardQuestionRepository = FlashCardQuestionRepository();
  int? courseId;
  int? subjectId;
  int? chapterId;
  int? topicId;

  Future<void> flashCardQuestionOnPressed(BuildContext context) async{
    if(courseId == null){
      errorMessage('Please select course');
    }else if(subjectId == null){
      errorMessage('PLease select subject');
    }else if(chapterId == null){
      errorMessage('please select chapter');
    }else if(topicId == null){
      errorMessage('please select topic');
    }else{
      final navigator = Navigator.of(context);
      final goRouter = GoRouter.of(context);
      mainLoading(context);
      await _fetchFlashCardQuestions(subjectId!, courseId!, topicId!, chapterId!);
      navigator.pop();
      if(uiStatus == UiStatus.success){
        goRouter.pushNamed(RouteConstants.flashCardResult);
      }else{
        errorMessage(message);
      }
    }
  }

  Future<void> _fetchFlashCardQuestions(int subjectId, int courseId, int topicId, int chapterId) async{
    try{
      uiStatus = UiStatus.loading;
      notifyListeners();
      var response = await _flashCardQuestionRepository.fetchFlashCardQuestions(subjectId: subjectId, courseId: courseId, topicId: topicId, chapterId: chapterId);
      questions.clear();
      questions.add(response);
      uiStatus = UiStatus.success;
    }on Failure catch(error){
      uiStatus = UiStatus.error;
      message = error.message;
      debugPrint('Error on fetch flash card question: $message');
    }catch(error){
      uiStatus = UiStatus.error;
      message = 'Something went wrong.Please try again';
      debugPrint('Error on fetch flash card question: $error');
    }
    notifyListeners();
  }

  void clear(){
    questions.clear();
    message = '';
    uiStatus = UiStatus.initial;
    courseId = 0;
    subjectId = 0;
    chapterId = 0;
    topicId = 0;
  }

}