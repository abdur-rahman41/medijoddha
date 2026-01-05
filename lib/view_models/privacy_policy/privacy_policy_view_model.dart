import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/model/privacy_policy/privacy_policy_model.dart';
import 'package:medijoddha/repository/privacy_policy/privacy_policy_repository.dart';
import 'package:medijoddha/reusable/widgets/error_message.dart';
import 'package:medijoddha/reusable/widgets/main_loading.dart';

class PrivacyPolicyViewModel extends ChangeNotifier{

  List<PrivacyPolicyModel> privacyPolicy = <PrivacyPolicyModel>[];
  UiStatus uiStatus = UiStatus.initial;
  String message = '';
  final _privacyPolicyRepository = PrivacyPolicyRepository();

  Future<void> privacyPolicyOnPressed(BuildContext context, int navigationId) async{
    final navigator = Navigator.of(context);
    final goRouter = GoRouter.of(context);
    mainLoading(context);
    await _fetchPrivacyPolicy();
    navigator.pop();
    if(uiStatus == UiStatus.success){
      if(navigationId == 1){
        goRouter.pushNamed(RouteConstants.aboutUs);
      }else if(navigationId == 2){
        goRouter.pushNamed(RouteConstants.privacyPolicy);
      }else if(navigationId == 3){
        goRouter.pushNamed(RouteConstants.termsAndCondition);
      }
    }else{
      errorMessage(message);
    }
  }

  Future<void> _fetchPrivacyPolicy() async{
    try{
      uiStatus = UiStatus.loading;
      var response = await _privacyPolicyRepository.fetchPrivacyPolicy();
      privacyPolicy.clear();
      privacyPolicy.add(response);
      uiStatus = UiStatus.success;
    }on Failure catch(error){
      uiStatus = UiStatus.error;
      message = error.message;
      debugPrint('Error on fetch privacy Policy: $message');
    }catch(error){
      uiStatus = UiStatus.error;
      message = error.toString();
      debugPrint('Error on fetch privacy Policy: $error');
    }
    notifyListeners();
  }

  void clear(){
    uiStatus = UiStatus.initial;
    message = '';
    privacyPolicy.clear();
  }

}