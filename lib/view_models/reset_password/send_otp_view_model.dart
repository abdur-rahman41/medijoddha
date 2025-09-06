import 'package:flutter/material.dart';
import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/model/reset_password/send_otp_model.dart';
import 'package:medijoddha/repository/reset_password/send_otp_repository.dart';
import 'package:medijoddha/reusable/widgets/error_message.dart';
import 'package:medijoddha/reusable/widgets/main_loading.dart';

class SendOtpViewModel extends ChangeNotifier{

  UiStatus uiStatus = UiStatus.initial;
  String message = '';
  final _sendOtpRepository = SendOtpRepository();
  final mobileNumber = TextEditingController();

  Future<void> sendOtpRepository(BuildContext context) async{
    final navigator = Navigator.of(context);
    mainLoading(context);
    SendOtpModel sendOtpModel = SendOtpModel(mobileNumber: mobileNumber.text);
    await _sendOtp(sendOtpModel.toJson());
    navigator.pop();
    if(uiStatus == UiStatus.success){

    }else{
      errorMessage(message);
    }
  }

  Future<void> _sendOtp(var data) async{
    try{
      uiStatus = UiStatus.loading;
      notifyListeners();
      var response = await _sendOtpRepository.sendOtp(data);
      message = response.message.toString();
      uiStatus = UiStatus.success;
    }on Failure catch(error){
      uiStatus = UiStatus.error;
      message = error.message;
      debugPrint('Error on send otp: $message');
    }catch(error){
      uiStatus = UiStatus.error;
      message = 'Something went wrong.Please try again';
      debugPrint('Error on send otp: $message');
    }
  }
}