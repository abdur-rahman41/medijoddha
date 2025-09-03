import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/model/auth/student/student_sign_in_model.dart';
import 'package:medijoddha/repository/student/student_sign_in_repository.dart';
import 'package:medijoddha/reusable/widgets/error_message.dart';
import 'package:medijoddha/reusable/widgets/main_loading.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StudentSignInViewModel extends ChangeNotifier{

  UiStatus uiStatus = UiStatus.initial;
  String message = '';
  TextEditingController mobileNumber = TextEditingController();
  TextEditingController password = TextEditingController();
  final _studentSignInRepository = StudentSignInRepository();

  Future<void> studentSignIn(BuildContext context) async{
    final goRouter = GoRouter.of(context);
    final navigator = Navigator.of(context);
    mainLoading(context);
    StudentSignInModel signInModel = StudentSignInModel(
      mobileNumber: mobileNumber.text, 
      password: password.text,
    );
    await _signIn(signInModel.toJson());
    navigator.pop();
    if(uiStatus == UiStatus.success){
      goRouter.pushNamed(RouteConstants.rootpage);
    }else{
      errorMessage(message);
    }
  }


  Future<void> _signIn(var data) async{
    try{
      uiStatus = UiStatus.loading;
      SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
      var response = await _studentSignInRepository.signIn(data);
      message = response.message.toString();
      sharedPreferences.setString('authorization', response.token.toString());
      uiStatus = UiStatus.success;
    }on Failure catch(error){
      uiStatus = UiStatus.error;
      message = error.message.toString();
      debugPrint('Error on sign in: $message');
    }
    catch(error){
      uiStatus = UiStatus.error;
      message = 'Something went wrong.Please try again';
      debugPrint('Error on sign in: $error');
    }
    notifyListeners();
  }

  void clear(){
    message = '';
    uiStatus = UiStatus.initial;
    mobileNumber.dispose();
    password.dispose();
  }
}