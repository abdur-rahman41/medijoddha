import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/global_navigator.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/resources/images/app_images.dart';
import 'package:medijoddha/view_models/chapter/chapter_view_model.dart';
import 'package:medijoddha/view_models/constant/id_view_model.dart';
import 'package:provider/provider.dart';

class FreeSectionData {

  static Map<String,String> freeSection = {
    'Chapter Wise MCQ' : AppImages.mcqOmr,
    'Chapter Wise Board Questions' : AppImages.board,
    'Board Wise Board Questions' : AppImages.board2,
    'Chapter Wise Test Paper Questions' : AppImages.chapter2,
    'School Wise Test Paper Questions' : AppImages.school,
    'University Wise Test Paper Questions' : AppImages.universityIcon,
    'Model Test' : AppImages.modelTest,
  };

  static void freeSectionIndex(BuildContext context,int index){
    final idViewModel = Provider.of<IdViewModel>(globalNavigatorKey.currentContext!,listen: false);
    final chapterViewModel = Provider.of<ChapterViewModel>(globalNavigatorKey.currentContext!,listen: false); 
    idViewModel.freeSectionIndex = index;
    idViewModel.isLectureMode = false;
    if(index==0){
      chapterViewModel.navigateIndex = 0;
      idViewModel.freeSectionIndex = index;
    }else if(index==1){
      chapterViewModel.navigateIndex = 2;
    }
    GoRouter.of(context).pushNamed(RouteConstants.courses);
  }

  static void freeSectionNavigation(){
    final idViewModel = Provider.of<IdViewModel>(globalNavigatorKey.currentContext!,listen: false);
    idViewModel.isLectureMode = false;
    if(idViewModel.freeSectionIndex==0){
      GoRouter.of(globalNavigatorKey.currentContext!).pushNamed(RouteConstants.chapter);
    }else if(idViewModel.freeSectionIndex==1){
      GoRouter.of(globalNavigatorKey.currentContext!).pushNamed(RouteConstants.chapter);
    }else if(idViewModel.freeSectionIndex==2){
      GoRouter.of(globalNavigatorKey.currentContext!).pushNamed(RouteConstants.boards);
    }else if(idViewModel.freeSectionIndex==3){
      GoRouter.of(globalNavigatorKey.currentContext!).pushNamed(RouteConstants.boards);
    }else if(idViewModel.freeSectionIndex==4){
      GoRouter.of(globalNavigatorKey.currentContext!).pushNamed(RouteConstants.schoolAndCollege);
    }else if(idViewModel.freeSectionIndex==5){
      GoRouter.of(globalNavigatorKey.currentContext!).pushNamed(RouteConstants.university);
    }else if(idViewModel.freeSectionIndex==6){
      GoRouter.of(globalNavigatorKey.currentContext!).pushNamed(RouteConstants.modelTest);
    }
  }

}