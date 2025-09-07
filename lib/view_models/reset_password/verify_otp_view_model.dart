import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/model/reset_password/verify_otp_model.dart';
import 'package:medijoddha/repository/reset_password/verify_otp_repository.dart';
import 'package:medijoddha/resources/data/otp_data.dart';
import 'package:medijoddha/reusable/widgets/error_message.dart';
import 'package:medijoddha/reusable/widgets/main_loading.dart';

class VerifyOtpViewModel extends ChangeNotifier{

  UiStatus uiStatus = UiStatus.initial;
  String message = '';
  final _verifyOtpRepository = VerifyOtpRepository();
  String? mobileNumber;
  final otpData = OtpData();

  Future<void> verifyOtpOnPressed(BuildContext context) async{
    final navigator = Navigator.of(context);
    final goRouter = GoRouter.of(context);
    mainLoading(context);
    VerifyOtpModel verifyOtpModel = VerifyOtpModel(
      mobileNumber: mobileNumber,
      otp: otpData.otpCode,
    );
    await _verifyOtp(verifyOtpModel.toJson());
    navigator.pop();
    if(uiStatus == UiStatus.success){
      goRouter.pushNamed(RouteConstants.resetPassword);
    }else{
      errorMessage(message);
    }
  }

  Future<void> _verifyOtp(var data) async{
    try{
      uiStatus = UiStatus.loading;
      notifyListeners();
      var response = await _verifyOtpRepository.verifyOtp(data);
      message = response.message.toString();
      uiStatus = UiStatus.success;
    }on Failure catch(error){
      uiStatus = UiStatus.error;
      message = error.message;
      debugPrint('Error on verify otp: $message');
    }catch(error){
      uiStatus = UiStatus.error;
      message = 'Something went wrong.Please try again';
      debugPrint('Error on verify otp: $message');
    }
    notifyListeners();
  }

  void clear(){
    uiStatus = UiStatus.initial;
    message = '';
    otpData.otpCode = '';
  }

}