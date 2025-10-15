import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/resources/images/app_images.dart';
import 'package:medijoddha/view_models/chapter/chapter_view_model.dart';
import 'package:medijoddha/view_models/constant/id_view_model.dart';
import 'package:provider/provider.dart';

class PremiumData {

  static Map<String,String> premiumPlan = {
    AppImages.live : 'Live Exam',
    AppImages.question : 'Ask any Questions/Doubt clear',
    AppImages.qAndA : 'Doubt Clear Questions',
    AppImages.chapter : 'Topic Wise Questions',
    AppImages.exam : 'Exam Maker',
    AppImages.suggetion : 'Suggestion Group',
    AppImages.graph : 'Central Result',
    AppImages.mcqOmr : 'Live Exam Result',
    AppImages.files : 'Central Question Archive',
    AppImages.topic : 'Search Any Topic',
  };

  static premiumNavigator(int index,BuildContext context){
    final idViewModel = Provider.of<IdViewModel>(context,listen: false);
    final chapterViewModel = Provider.of<ChapterViewModel>(context,listen: false);
    if(index==0){

    }else if(index==1){
      GoRouter.of(context).pushNamed(RouteConstants.askQuestion);
    }else if(index==2){
      GoRouter.of(context).pushNamed(RouteConstants.doubtClear);
    }else if(index==3){
      idViewModel.freeSectionIndex = 1;
      chapterViewModel.navigateIndex = 1;
      GoRouter.of(context).pushNamed(RouteConstants.courses);
    }else if(index==4){
      GoRouter.of(context).pushNamed(RouteConstants.examMaker);
    }else if(index==5){
      GoRouter.of(context).pushNamed(RouteConstants.suggetionGroup);
    }else if(index==6){
      GoRouter.of(context).pushNamed(RouteConstants.centralResult);
    }else if(index==7){
      GoRouter.of(context).pushNamed(RouteConstants.liveExamResult);
    }else if(index==8){
      GoRouter.of(context).pushNamed(RouteConstants.centralQuestionArchieve);
    }else if(index==9){
      GoRouter.of(context).pushNamed(RouteConstants.searchAnyTopic);
    }
  }

}