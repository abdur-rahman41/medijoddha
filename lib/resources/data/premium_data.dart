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
    AppImages.chapter : 'Topic Wise Questions',
    AppImages.flashCard : 'Flashcard',
    AppImages.mnemonics : 'Mnemonics',
    AppImages.videoLecture : 'Video Lecture & Lecture Note',
    AppImages.question : 'Ask any Questions/Doubt clear',
    AppImages.qAndA : 'Doubt Clear Questions',
    AppImages.exam : 'Exam Maker',
    AppImages.suggetion : 'Suggestion Group',
    AppImages.graph : 'Central Result',
    AppImages.mcqOmr : 'Live Exam Result',
    AppImages.files : 'Central Question Archive',
    AppImages.topic : 'Search Any Topic',
    AppImages.lecture : 'Video Lecture',
  };

  static premiumNavigator(int index,BuildContext context){
    final idViewModel = Provider.of<IdViewModel>(context,listen: false);
    final chapterViewModel = Provider.of<ChapterViewModel>(context,listen: false);
    if(index==0){
      GoRouter.of(context).pushNamed(RouteConstants.liveExam);
    }else if(index==1){
      idViewModel.freeSectionIndex = 1;
      chapterViewModel.navigateIndex = 1;
      GoRouter.of(context).pushNamed(RouteConstants.courses);
    }else if(index==2){
      GoRouter.of(context).pushNamed(RouteConstants.flashCard);
    }else if(index==3){
      GoRouter.of(context).pushNamed(RouteConstants.mnemonics);
    }else if(index==5){
      GoRouter.of(context).pushNamed(RouteConstants.askQuestion);
    }else if(index==6){
      GoRouter.of(context).pushNamed(RouteConstants.doubtClear);
    }else if(index==7){
      GoRouter.of(context).pushNamed(RouteConstants.examMaker);
    }else if(index==8){
      GoRouter.of(context).pushNamed(RouteConstants.suggetionGroup);
    }else if(index==9){
      GoRouter.of(context).pushNamed(RouteConstants.centralResult);
    }else if(index==10){
      GoRouter.of(context).pushNamed(RouteConstants.liveExamResult);
    }else if(index==11){
      GoRouter.of(context).pushNamed(RouteConstants.centralQuestionArchieve);
    }else if(index==12){
      GoRouter.of(context).pushNamed(RouteConstants.searchAnyTopic);
    }else if(index==13){
      idViewModel.isLectureMode = true;
      GoRouter.of(context).pushNamed(RouteConstants.courses);
    }
  }

}