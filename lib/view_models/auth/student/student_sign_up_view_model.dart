import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/model/auth/student/student_sign_up_model.dart';
import 'package:medijoddha/repository/student/student_sign_up_repository.dart';
import 'package:medijoddha/reusable/widgets/error_message.dart';
import 'package:medijoddha/reusable/widgets/main_loading.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StudentSignUpViewModel extends ChangeNotifier{

  String message = '';
  UiStatus uiStatus = UiStatus.initial;
  final _studentSignUpRepository = StudentSignUpRepository();

  Future<void> studentSignUpOnPressed(BuildContext context,String fullName,String mobileNumber,String password) async{
    if(fullName.isEmpty){
      errorMessage("Full name can't be empty");
    }else if(mobileNumber.isEmpty){
      errorMessage("Mobile number can't be empty");
    }else if(password.isEmpty){
      errorMessage("Password can't be empty");
    }else{
      final gorouter = GoRouter.of(context);
      final navigator = Navigator.of(context);
      mainLoading(context);
      StudentSignUpModel studentSignUpModel = StudentSignUpModel(
        fullName: fullName,
        mobileNumber: mobileNumber,
        password: password,
      );
      await _studentSignUp(studentSignUpModel.toJson());
      navigator.pop();
      if(uiStatus == UiStatus.success){
        gorouter.goNamed(RouteConstants.registrationSuccess);
      }else{
        errorMessage(message);
      }
    }
  }

  Future<void> _studentSignUp(var data) async{
    try{
      uiStatus = UiStatus.loading;
      SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
      notifyListeners();
      var response = await _studentSignUpRepository.studentSignUp(data);
      sharedPreferences.setString('authorization', response.token.toString());
      message = response.message.toString();
      uiStatus = UiStatus.success;
    }on Failure catch(error){
      uiStatus = UiStatus.error;
      message = error.message;
      debugPrint('Error on sign up: $message');
    }catch(error){
      uiStatus = UiStatus.error;
      message = 'Something went wrong.Please try again.';
      debugPrint('Error on sign up: $error');
    }
    notifyListeners();
  }

  void clear(){
    message = '';
    uiStatus = UiStatus.initial;
  }
}