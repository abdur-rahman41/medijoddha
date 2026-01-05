import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/model/app_guideline/app_guideline_model.dart';
import 'package:medijoddha/repository/app_guideline/app_guideline_repository.dart';
import 'package:medijoddha/reusable/widgets/error_message.dart';
import 'package:medijoddha/reusable/widgets/main_loading.dart';

class AppGuidelineViewModel extends ChangeNotifier{

  List<AppGuidelineModel> appGuideline = <AppGuidelineModel>[];
  UiStatus uiStatus = UiStatus.initial;
  UiStatus moreStatus = UiStatus.initial;
  String message = '';
  String videoUrl = '';
  final _appGuidelineRepository = AppGuidelineRepository();

  Future<void> fetchChaptersOnPressed(BuildContext context) async{
    final navigator= Navigator.of(context);
    final goRouter = GoRouter.of(context);
    mainLoading(context);
    await _fetchchapters();
    navigator.pop();
    if(uiStatus == UiStatus.success){
      goRouter.pushNamed(RouteConstants.appGuideline);
    }else{
      errorMessage(message);
    }
  }

  Future<void> _fetchchapters() async{
    try{
      uiStatus = UiStatus.loading;
      notifyListeners();
      var response = await _appGuidelineRepository.fetchAppGuideline(1);
      appGuideline.clear();
      appGuideline.add(response);
      uiStatus = UiStatus.success;
    }on Failure catch(error){
      uiStatus = UiStatus.error;
      message = error.message;
      debugPrint('Error on fetch app guideline: $message');
    }catch(error){
      uiStatus = UiStatus.error;
      message = 'Something went wrong.Please try again.';
      debugPrint('Error on fetch app guideline: $message');
    }
    notifyListeners();
  }

  ScrollController scrollController = ScrollController();

  void onMaxScroll(){
    if(scrollController.position.pixels == scrollController.position.maxScrollExtent){
      if(moreStatus != UiStatus.loading){
        _loadMoreChapter();
      }
    }
  }

  Future<void> _loadMoreChapter() async{
    if(appGuideline.first.pagination!.hasNext! == true){
      try{
        moreStatus = UiStatus.loading;
        notifyListeners();
        var response = await _appGuidelineRepository.fetchAppGuideline(appGuideline.first.pagination!.currentPage! + 1);
        for(var data in response.guidelines!){
          appGuideline.first.guidelines!.add(data);
        }
        appGuideline.first.pagination = response.pagination;
        moreStatus = UiStatus.success;
      }on Failure catch(error){
        moreStatus = UiStatus.error;
        debugPrint('Error on fetch app guideline: $error');
      }catch(error){
        moreStatus = UiStatus.error;
        debugPrint('Error on fetch app guideline: ${error.toString()}');
      }
      notifyListeners();
    }
  }

  void clear(){
    uiStatus = UiStatus.initial;
    moreStatus = UiStatus.initial;
    message = '';
    appGuideline.clear();
  }

}