import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/model/exam_maker/exam_maker_model.dart';
import 'package:medijoddha/repository/exam_maker/exam_maker_repository.dart';
import 'package:medijoddha/reusable/widgets/error_message.dart';
import 'package:medijoddha/reusable/widgets/main_loading.dart';
import 'package:medijoddha/reusable/widgets/success_message.dart';
import 'package:medijoddha/view_models/courses/course_view_model.dart';
import 'package:medijoddha/view_models/program/program_view_model.dart';
import 'package:medijoddha/view_models/subject/subject_view_model.dart';
import 'package:provider/provider.dart';

class ExamMakerViewModel extends ChangeNotifier{

  UiStatus uiStatus = UiStatus.initial;
  String message = '';
  final _examMakerRepository = ExamMakerRepository();
  final duration = TextEditingController();
  final numberOfQuestions = TextEditingController();
  String? questionTypes;
  String? subjectName;
  String? courseName;
  String? programName;

  void selectQuestionType(String? value){
    questionTypes = value;
  }
  void selectSubject(String? value){
    subjectName = value;
  }
  void selectCourse(String? value){
    courseName = value;
  }
  void selectProgram(String? value){
    programName = value;
  }

  bool checkvalidation(){
    if(questionTypes == null){
      errorMessage('Please select question type');
      return false;
    }else if(programName==null){
      errorMessage('Please select program');
      return false;
    }else if(subjectName==null){
      errorMessage('Please select subject');
      return false;
    }else if(courseName==null){
      errorMessage('Please select course');
      return false;
    }else if(numberOfQuestions.text.isEmpty){
      errorMessage('Please enter question number');
      return false;
    }else if(duration.text.isEmpty){
      errorMessage('Please enter exam duration(minute)');
      return false;
    }
    return true;
  }

  Future<void> makeExamOnPressed(BuildContext context) async{
    bool isFormvalidate =  checkvalidation();
    if(isFormvalidate){
      final navigator = Navigator.of(context);
      final goRouter = GoRouter.of(context);
      final subjectViewModel = Provider.of<SubjectViewModel>(context,listen: false);
      final courseViewModel = Provider.of<CourseViewModel>(context,listen: false);
      final programViewModel = Provider.of<ProgramViewModel>(context,listen: false);
      mainLoading(context);
      ExamMakerModel examMakerModel = ExamMakerModel(
        userId: 1,
        //userId: int.parse('userIdShouldReplace'),
        courseId: courseViewModel.courseMap[courseName],
        programId: programViewModel.programMap[programName],
        subjectId: subjectViewModel.subjectMap[subjectName],
        questionTypes: questionTypes,
        timeDuration: int.parse(duration.text),
        numberOfQuestions: int.parse(numberOfQuestions.text),
      );
      await _makeExam(examMakerModel.toJson());
      navigator.pop();
      if(uiStatus == UiStatus.success){
        goRouter.pop();
        successMessage(message);
      }else{
        errorMessage(message);
      }
    }
  }

  Future<void> _makeExam(var data) async{
    try{
      uiStatus = UiStatus.loading;
      var response = await _examMakerRepository.makeExam(data);
      message = response.message.toString();
      uiStatus = UiStatus.success;
    }on Failure catch(error){
      uiStatus = UiStatus.error;
      message = error.message;
      debugPrint('Error on make exam: $message');
    }catch(error){
      uiStatus = UiStatus.error;
      message = error.toString();
      debugPrint('Error on make exam: ${error.toString()}');
    }
  }

  void clear(){
    questionTypes = null;
    programName = null;
    subjectName = null;
    courseName = null;
    numberOfQuestions.text = '';
    duration.text = '';
  }

}