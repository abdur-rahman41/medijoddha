import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/resources/images/app_images.dart';
import 'package:medijoddha/view_models/medical_admission/medical_admission_process_view_model.dart';
import 'package:medijoddha/view_models/medical_admission/medical_college_view_model.dart';
import 'package:medijoddha/view_models/medical_admission/medical_notice_view_model.dart';
import 'package:provider/provider.dart';

class MedicalAdmissionData {

  static Map<String,String> medicalAddmissioninfo = {
    AppImages.medicalReport : 'Admission Process',
    AppImages.notice : 'Admission Notice',
    AppImages.medicalCollege : 'Medical College',
    AppImages.eligiblity : 'Eligibility Check',
  };

  static void medicalAddmissionNavigation(BuildContext context,int index){
    final medicalAdmissionProcessViewModel = Provider.of<MedicalAdmissionProcessViewModel>(context,listen: false);
    final medicalNoticeViewModel = Provider.of<MedicalNoticeViewModel>(context,listen: false);
    final medicalCollegeViewModel = Provider.of<MedicalCollegeViewModel>(context,listen: false);
    if(index==0){
      medicalAdmissionProcessViewModel.fetchMedicalAdmissionProcessOnPressed(context);
    }else if(index==1){
      medicalNoticeViewModel.fetchMedicalAdmissionProcessOnPressed(context);
    }else if(index==2){
      medicalCollegeViewModel.fetchMedicalCollegeOnPressed(context);
    }else if(index==3){
      GoRouter.of(context).pushNamed(RouteConstants.eligiblityCheck);
    }
  }

}