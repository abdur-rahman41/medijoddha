import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/global_navigator.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/resources/images/app_images.dart';
import 'package:medijoddha/view_models/chapter/chapter_view_model.dart';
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

  static void freeSectionNavigation(int index){
    final chapterViewModel = Provider.of<ChapterViewModel>(globalNavigatorKey.currentContext!,listen: false);
    if(index==0){
      chapterViewModel.isTopicPage = false;
      GoRouter.of(globalNavigatorKey.currentContext!).pushNamed(RouteConstants.chapter);
    }else if(index==1){

    }else if(index==2){
      GoRouter.of(globalNavigatorKey.currentContext!).pushNamed(RouteConstants.boards);
    }else if(index==3){
      GoRouter.of(globalNavigatorKey.currentContext!).pushNamed(RouteConstants.boards);
    }else if(index==4){
      GoRouter.of(globalNavigatorKey.currentContext!).pushNamed(RouteConstants.schoolAndCollege);
    }else if(index==5){
      GoRouter.of(globalNavigatorKey.currentContext!).pushNamed(RouteConstants.university);
    }else if(index==6){
      GoRouter.of(globalNavigatorKey.currentContext!).pushNamed(RouteConstants.modelTest);
    }
  }

}