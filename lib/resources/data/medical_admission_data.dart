import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/resources/images/app_images.dart';

class MedicalAdmissionData {

  static Map<String,String> medicalAddmissioninfo = {
    AppImages.medicalReport : 'Admission Process',
    AppImages.notice : 'Admission Notice',
    AppImages.medicalCollege : 'Medical College',
    AppImages.eligiblity : 'Eligibility Check',
  };

  static void medicalAddmissionNavigation(BuildContext context,int index){
    if(index==0){
      GoRouter.of(context).pushNamed(RouteConstants.medicalAdmissionProcess);
    }else if(index==1){
      GoRouter.of(context).pushNamed(RouteConstants.medicalAdmissionNotice);
    }else if(index==2){
      GoRouter.of(context).pushNamed(RouteConstants.medicalColleges);
    }else if(index==3){
      GoRouter.of(context).pushNamed(RouteConstants.eligiblityCheck);
    }
  }

}