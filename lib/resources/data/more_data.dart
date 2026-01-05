import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/resources/images/app_images.dart';
import 'package:medijoddha/view_models/app_guideline/app_guideline_view_model.dart';
import 'package:medijoddha/view_models/contact_us/contact_us_view_model.dart';
import 'package:medijoddha/view_models/favourite/favourite_view_model.dart';
import 'package:medijoddha/view_models/privacy_policy/privacy_policy_view_model.dart';
import 'package:medijoddha/view_models/social_media/social_media_view_model.dart';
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
    final privacyPolicyViewModel = Provider.of<PrivacyPolicyViewModel>(context,listen: false);
    final socialMediaViewModel = Provider.of<SocialMediaViewModel>(context,listen: false);
    final appGuidelineViewModel = Provider.of<AppGuidelineViewModel>(context,listen: false);
    final contactUsViewModel = Provider.of<ContactUsViewModel>(context,listen: false);
    if(index==0){
      GoRouter.of(context).pushNamed(RouteConstants.medicalAdmissionInformation);
    }else if(index==3){
      appGuidelineViewModel.fetchChaptersOnPressed(context);
    }else if(index==4){
      contactUsViewModel.contactUsOnPressed(context);
    }else if(index==5){
      socialMediaViewModel.socialMediaOnPressed(context);
    }else if(index==8){
      privacyPolicyViewModel.privacyPolicyOnPressed(context, 1);
    }else if(index==9){
      privacyPolicyViewModel.privacyPolicyOnPressed(context, 2);
    }else if(index==10){
      privacyPolicyViewModel.privacyPolicyOnPressed(context, 3);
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