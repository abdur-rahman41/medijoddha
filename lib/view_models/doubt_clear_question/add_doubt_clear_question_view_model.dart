import 'dart:io';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/model/double_clear_question/add_doubt_clear_question_model.dart';
import 'package:medijoddha/repository/doubt_clear_question/add_doubt_clear_question_repository.dart';
import 'package:medijoddha/resources/service/image_picker_service.dart';
import 'package:medijoddha/reusable/widgets/error_message.dart';
import 'package:medijoddha/reusable/widgets/main_loading.dart';
import 'package:medijoddha/reusable/widgets/success_message.dart';

class AddDoubtClearQuestionViewModel extends ChangeNotifier{
  
  UiStatus uiStatus = UiStatus.initial;
  String message = '';
  final _addDoubtClearQuestionRepository = AddDoubtClearQuestionRepository();
  TextEditingController name = TextEditingController();
  TextEditingController question = TextEditingController();
  final image = ImagePickerService();

  Future<void> addDoubtQuestionOnPressed(BuildContext context) async{
    final navigator = Navigator.of(context);
    final goRouter = GoRouter.of(context);
    mainLoading(context);
    AddDoubtClearQuestionModel addDoubtClearQuestionModel = AddDoubtClearQuestionModel(
      name: name.text, 
      question: question.text, 
      image: image.pickedImage !=null ? File(image.pickedImage!.path) : null,
      programId: '1', 
      userId: 'userIdShouldReplaced',
    );
    await _addDoubtQuestion(addDoubtClearQuestionModel);
    navigator.pop();
    if(uiStatus == UiStatus.success){
      successMessage(message);
      goRouter.pop();
    }else{
      errorMessage(message);
    }
  }

  Future<void> _addDoubtQuestion(AddDoubtClearQuestionModel addDoubtClearQuestionModel) async{
    try{
      uiStatus = UiStatus.loading;
      await _addDoubtClearQuestionRepository.addDoubtQuestion(addDoubtClearQuestionModel);
      message = 'Your question submitted successfully';
      uiStatus = UiStatus.success;
    }on Failure catch(error){
      uiStatus = UiStatus.error;
      message = error.message;
      debugPrint('Error on add doubt question: $message');
    }catch(error){
      uiStatus = UiStatus.error;
      message = 'Something went wrong.Please try again';
      debugPrint('Error on add doubt question: $message');
    }
  }

  void clear(){
    uiStatus = UiStatus.initial;
    message = '';
    name.text = '';
    question.text = '';
    image.pickedImage = null;
  }
  
}