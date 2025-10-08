import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/reusable/widgets/error_message.dart';
import 'package:medijoddha/view_models/profile/student_profile_view_model.dart';
import 'package:provider/provider.dart';

class AppBaseController {

  void fetchRequiredAppInfo(BuildContext context,bool isLoading) async{
    final navigator = Navigator.of(context);
    final goRouter = GoRouter.of(context);
    final studentProfileViewModel = Provider.of<StudentProfileViewModel>(context,listen: false);
    await studentProfileViewModel.fetchStudentProfile();
    if(isLoading){
      navigator.pop();
    }
    if(studentProfileViewModel.uiStatus == UiStatus.success){
      goRouter.goNamed(RouteConstants.rootpage);
    }else{
      goRouter.goNamed(RouteConstants.signIn);
      errorMessage('Something went wrong.Please try again');
    }
  }

}