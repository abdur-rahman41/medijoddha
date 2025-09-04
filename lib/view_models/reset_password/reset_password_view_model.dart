import 'package:flutter/material.dart';
import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/model/reset_password/reset_password_model.dart';
import 'package:medijoddha/repository/reset_password/reset_password_repository.dart';
import 'package:medijoddha/reusable/widgets/error_message.dart';
import 'package:medijoddha/reusable/widgets/main_loading.dart';

class ResetPasswordViewModel extends ChangeNotifier{

  UiStatus uiStatus = UiStatus.initial;
  String message = '';
  final _resetPasswordRepository = ResetPasswordRepository();
  TextEditingController password = TextEditingController();

  Future<void> resetPasswordOnPressed(BuildContext context) async{
    final navigator = Navigator.of(context);
    mainLoading(context);
    ResetPasswordModel resetPasswordModel = ResetPasswordModel(
      userId: 1,
      newPassword: password.text,
    );
    await _resetPassword(resetPasswordModel.toJson());
    navigator.pop();
    if(uiStatus == UiStatus.success){

    }else{
      errorMessage(message);
    }
  }

  Future<void> _resetPassword(var data) async{
    try{
      uiStatus = UiStatus.loading;
      notifyListeners();
      var response = await _resetPasswordRepository.resetPassword(data);
      uiStatus = UiStatus.success;
    }on Failure catch(error){
      uiStatus = UiStatus.error;
      message = error.message;
      debugPrint('Error on reset password: $message');
    }catch(error){
      uiStatus = UiStatus.error;
      message = 'Something went wrong.Please try again.';
      debugPrint('Error on reset password: $message');
    }
  }
}