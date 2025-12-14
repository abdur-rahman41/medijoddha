import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/resources/images/app_images.dart';
import 'package:medijoddha/view_models/favourite/favourite_view_model.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MoreData {

  static Map<String,String> moreData = {
    AppImages.medicalReport : 'Medical Admission Information',
    AppImages.routine : 'Routine',
    AppImages.myResult : 'My Result',
    AppImages.videoIcon : 'App Guideline',
    AppImages.messageIcon : 'Contact Us',
    AppImages.socialMedia : 'Social Media',
    AppImages.password : 'Change Password',
    AppImages.language : 'Language',
    AppImages.info : 'About Us',
    AppImages.shield : 'Privacy Policy',
    AppImages.journal : 'Terms & Condition',
    AppImages.logout : 'Logout',
  };

  static void morePageNavigation(BuildContext context,int index) async{
    final goRouter = GoRouter.of(context);
    if(index==0){
      GoRouter.of(context).pushNamed(RouteConstants.medicalAdmissionInformation);
    }else if(index==3){
      GoRouter.of(context).pushNamed(RouteConstants.appGuideline);
    }else if(index==11){
      final favouriteViewModel = Provider.of<FavouriteViewModel>(context,listen: false);
      favouriteViewModel.uiStatus = UiStatus.initial;
      favouriteViewModel.moreStatus = UiStatus.initial;
      SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
      sharedPreferences.remove('authorization');
      goRouter.goNamed(RouteConstants.signIn);
    }
  }

}