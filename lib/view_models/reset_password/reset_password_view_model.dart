import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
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
  TextEditingController confirmPassword = TextEditingController();

  Future<void> resetPasswordOnPressed(BuildContext context) async{
    if(password.text.isEmpty){
      errorMessage('Please enter a new password');
    }else if(confirmPassword.text.isEmpty){
      errorMessage('Please eneter a confirm password');
    }else if(password.text != confirmPassword.text){
      errorMessage('Password & Confirm password does not match');
    }else{
      final navigator = Navigator.of(context);
      final goRouter = GoRouter.of(context);
      mainLoading(context);
      ResetPasswordModel resetPasswordModel = ResetPasswordModel(
        userId: 1,
        newPassword: password.text,
      );
      await _resetPassword(resetPasswordModel.toJson());
      navigator.pop();
      if(uiStatus == UiStatus.success){
        goRouter.goNamed(RouteConstants.signIn);
      }else{
        errorMessage(message);
      }
    }
  }

  Future<void> _resetPassword(var data) async{
    try{
      uiStatus = UiStatus.loading;
      notifyListeners();
      await _resetPasswordRepository.resetPassword(data);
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

  void clear(){
    uiStatus = UiStatus.initial;
    message = '';
    password.dispose();
    confirmPassword.dispose();
  }
}