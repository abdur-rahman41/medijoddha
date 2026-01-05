import 'package:flutter/material.dart';
import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/model/report/question_report_model.dart';
import 'package:medijoddha/repository/report/question_report_repository.dart';
import 'package:medijoddha/resources/service/image_picker_service.dart';
import 'package:medijoddha/reusable/widgets/error_message.dart';
import 'package:medijoddha/reusable/widgets/main_loading.dart';
import 'package:medijoddha/reusable/widgets/success_message.dart';
import 'package:medijoddha/view_models/constant/id_view_model.dart';
import 'package:medijoddha/view_models/profile/student_profile_view_model.dart';
import 'package:provider/provider.dart';

class QuestionReportViewModel extends ChangeNotifier{

  UiStatus uiStatus = UiStatus.initial;
  String message = '';
  final report = TextEditingController();
  final imagePickerService = ImagePickerService();
  final _questionReportRepository = QuestionReportRepository();

  Future<void> reportOnPressed(BuildContext context, int questionId) async{
    final idViewModel = Provider.of<IdViewModel>(context,listen: false);
    final studentProfileViewModel = Provider.of<StudentProfileViewModel>(context,listen: false);
    if(report.text.isEmpty){
      errorMessage("Please write your opinion about this question");
    }else{
      final navigator = Navigator.of(context);
      mainLoading(context);
      QuestionReportModel questionReportModel = QuestionReportModel(
        courseId: idViewModel.courseId.toString(),
        subjectId: idViewModel.subjectId.toString(),
        questionId: questionId.toString(),
        reportedBy: studentProfileViewModel.profile.first.user!.id.toString(),
        report: report.text,
        image: imagePickerService.pickedImage
      );
      await _report(questionReportModel);
      navigator.pop();
      report.text = '';
      imagePickerService.pickedImage = null;
      if(uiStatus == UiStatus.success){
        successMessage(message);
      }else{
        navigator.pop();
        errorMessage(message);
      }
    }
  }


  Future<void> _report(QuestionReportModel questionReportModel) async{
    try{
      uiStatus = UiStatus.loading;
      var response = await _questionReportRepository.report(questionReportModel);
      message = response.message.toString();
      uiStatus = UiStatus.success;
    }on Failure catch(error){
      uiStatus = UiStatus.error;
      message = error.message.toString();
      debugPrint('Error on question report: $message');
    }
    catch(error){
      uiStatus = UiStatus.error;
      message = 'Something went wrong.Please try again';
      debugPrint('Error on question report: $error');
    }
    notifyListeners();
  }

  void clear(){
    message = '';
    uiStatus = UiStatus.initial;
  }
  
}