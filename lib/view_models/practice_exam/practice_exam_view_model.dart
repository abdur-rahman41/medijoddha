import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/model/exam_maker/exam_maker_model.dart';
import 'package:medijoddha/model/practice_exam/practice_exam_model.dart';
import 'package:medijoddha/repository/practice_exam/practice_exam_repository.dart';
import 'package:medijoddha/reusable/widgets/error_message.dart';
import 'package:medijoddha/reusable/widgets/main_loading.dart';
import 'package:medijoddha/view_models/exam/exam_view_model.dart';
import 'package:medijoddha/view_models/practice_exam/practice_exam_submit_view_model.dart';
import 'package:medijoddha/view_models/profile/student_profile_view_model.dart';
import 'package:provider/provider.dart';

class PracticeExamViewModel extends ChangeNotifier{

  List<PracticeExamModel> questions = <PracticeExamModel>[];
  Map<int,String> answeredQuestions = <int,String>{};
  UiStatus uiStatus = UiStatus.initial;
  String message = '';
  int totalTimeTaken = 50; //need to change
  int totalQuestion = 5; //need to change
  final _practiceExamRepository = PracticeExamRepository();

  Future<void> fetchQuestionsOnPressed(BuildContext context, PracticeExamId practiceExamId) async{
    final navigator = Navigator.of(context);
    final goRouter = GoRouter.of(context);
    final examViewModel = Provider.of<ExamViewModel>(context,listen: false);
    final studentProfileViewModel = Provider.of<StudentProfileViewModel>(context,listen: false);
    final practiceExamSubmitViewModel = Provider.of<PracticeExamSubmitViewModel>(context,listen: false);
    mainLoading(context);
    practiceExamId.totalQuestion = int.parse(examViewModel.questionNumber.text);
    await _fetchQuestions(practiceExamId);
    navigator.pop();
    if(uiStatus == UiStatus.success && questions.isNotEmpty && questions.first.questions!.isNotEmpty){
      practiceExamSubmitViewModel.totalQuestion = questions.first.questions!.length;
      practiceExamSubmitViewModel.timeDuration = totalTimeTaken;
      await practiceExamSubmitViewModel.insertId(
        userId: studentProfileViewModel.profile.first.user!.id!,
        subjectId: practiceExamId.subjectId!,
        chapterId: practiceExamId.chapterId!,
        isBoard: practiceExamId.isBoard!,
        topicId: practiceExamId.topicId,
        totalTimeTaken: totalTimeTaken,
      );
      await practiceExamSubmitViewModel.convertQuestion(questions.first.questions!);
      goRouter.pushNamed(RouteConstants.practiceExam);
    }else if(uiStatus == UiStatus.success && questions.first.questions!.isEmpty){
      errorMessage('No Exam Found');
    }else{
      errorMessage(message);
    }
  }

  Future<void> _fetchQuestions(PracticeExamId practiceExamId) async{
    try{
      uiStatus = UiStatus.loading;
      var response = await _practiceExamRepository.fetchPracticeQuestion(practiceExamId);
      questions.clear();
      questions.add(response);
      uiStatus = UiStatus.success;
    }on Failure catch(error){
      uiStatus = UiStatus.error;
      message = error.message;
      debugPrint('Error on fetch practice question: $message');
    }catch(error){
      uiStatus = UiStatus.error;
      message = 'Exam not found';
      debugPrint('Error on fetch practice question: ${error.toString()}');
    }
  }

  void answer({required int questionId, required String userAnswer}){
    answeredQuestions[questionId] = userAnswer;
    notifyListeners();
  }

  Future<void> convertExamMaker(Exam exam) async{
    PracticeExamModel practiceExamModel = PracticeExamModel(
      success: true,
      questions: exam.examQuestions!.map((question) {
        return Questions(
          id: question.id,
          topicId: null,
          chapterId: null,
          subjectId: null,
          answer: question.answer,
          answerImage: null,
          des: '',
          desImage: null,
          option1: question.option1,
          option2: question.option2,
          option3: question.option3,
          option4: question.option4,
          option5: question.option5,
          question: question.question,
          option1Image: null,
          option2Image: null,
          option3Image: null,
          option4Image: null,
          option5Image: null,
          questionImage: null,
        );
      }).toList(),
    );
    questions.clear();
    questions.add(practiceExamModel);
  }
  
  void clear(){
    uiStatus = UiStatus.initial;
    message = '';
    questions.clear();
    answeredQuestions.clear();
  }

}