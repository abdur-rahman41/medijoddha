import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/model/social_media/social_media_model.dart';
import 'package:medijoddha/repository/social_media/social_media_repository.dart';
import 'package:medijoddha/reusable/widgets/error_message.dart';
import 'package:medijoddha/reusable/widgets/main_loading.dart';

class SocialMediaViewModel extends ChangeNotifier{

  List<SocialMediaModel> socialMedia = <SocialMediaModel>[];
  UiStatus uiStatus = UiStatus.initial;
  String message = '';
  final _socialMediaRepository = SocialMediaRepository();

  Future<void> socialMediaOnPressed(BuildContext context) async{
    final navigator = Navigator.of(context);
    final goRouter = GoRouter.of(context);
    mainLoading(context);
    await _fetchSocialMedia();
    navigator.pop();
    if(uiStatus == UiStatus.success){
      goRouter.pushNamed(RouteConstants.socialMedia);
    }else{
      errorMessage(message);
    }
  }

  Future<void> _fetchSocialMedia() async{
    try{
      uiStatus = UiStatus.loading;
      var response = await _socialMediaRepository.fetchSocialMedia();
      socialMedia.clear();
      socialMedia.add(response);
      uiStatus = UiStatus.success;
    }on Failure catch(error){
      uiStatus = UiStatus.error;
      message = error.message;
      debugPrint('Error on fetch social media: $message');
    }catch(error){
      uiStatus = UiStatus.error;
      message = error.toString();
      debugPrint('Error on fetch social media: $error');
    }
    notifyListeners();
  }

  void clear(){
    uiStatus = UiStatus.initial;
    message = '';
    socialMedia.clear();
  }

}