import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/model/lecture/lecture_model.dart';
import 'package:medijoddha/repository/lecture/lecture_repository.dart';
import 'package:medijoddha/reusable/widgets/error_message.dart';
import 'package:medijoddha/reusable/widgets/main_loading.dart';

class LectureViewModel extends ChangeNotifier{

  List<LeactureModel> lectures = <LeactureModel>[];
  UiStatus uiStatus = UiStatus.initial;
  UiStatus moreStatus = UiStatus.initial;
  String message = '';
  final _lectureRepository = LectureRepository();
  int? subjectId;

  Future<void> lectureOnPressed(BuildContext context) async{
    final navigator = Navigator.of(context);
    final goRouter = GoRouter.of(context);
    mainLoading(context);
    await _fetchLecture();
    navigator.pop();
    if(uiStatus == UiStatus.success){
      goRouter.pushNamed(RouteConstants.lecture);
    }else{
      errorMessage(message);
    }
  }

  Future<void> _fetchLecture() async{
    try{
      uiStatus = UiStatus.loading;
      notifyListeners();
      var response = await _lectureRepository.fetchLecture(1, subjectId!);
      lectures.clear();
      lectures.add(response);
      uiStatus = UiStatus.success;
    }on Failure catch(error){
      uiStatus = UiStatus.error;
      message = error.message;
      debugPrint('Error on fetch lecture: $message');
    }catch(error){
      uiStatus = UiStatus.error;
      message = 'Something went wrong.Please try again.';
      debugPrint('Error on fetch lecture: $message');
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
    if(lectures.first.pagination!.hasNext! == true){
      try{
        moreStatus = UiStatus.loading;
        notifyListeners();
        var response = await _lectureRepository.fetchLecture(lectures.first.pagination!.currentPage! + 1, subjectId!);
        for(var data in response.lectures!){
          lectures.first.lectures!.add(data);
        }
        lectures.first.pagination = response.pagination;
        moreStatus = UiStatus.success;
      }on Failure catch(error){
        moreStatus = UiStatus.error;
        debugPrint('Error on fetch fetch lectures: $error');
      }catch(error){
        moreStatus = UiStatus.error;
        debugPrint('Error on fetch fetch lectures: ${error.toString()}');
      }
      notifyListeners();
    }
  }

  void clear(){
    uiStatus = UiStatus.initial;
    moreStatus = UiStatus.initial;
    message = '';
    lectures.clear();
  }

}