import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/model/medical_admission/medical_college_model.dart';
import 'package:medijoddha/repository/medical_admission/medical_college_repository.dart';
import 'package:medijoddha/reusable/widgets/error_message.dart';
import 'package:medijoddha/reusable/widgets/main_loading.dart';

class MedicalCollegeViewModel extends ChangeNotifier{

  List<MedicalCollegeModel> medicalColleges = <MedicalCollegeModel>[];
  UiStatus uiStatus = UiStatus.initial;
  UiStatus moreStatus = UiStatus.initial;
  String message = '';
  int? collegeIndex;
  final _medicalCollegeRepository = MedicalCollegeRepository();

  Future<void> fetchMedicalCollegeOnPressed(BuildContext context) async{
    final navigator = Navigator.of(context);
    final goRouter = GoRouter.of(context);
    mainLoading(context);
    await _fetchMedicalCollege();
    navigator.pop();
    if(uiStatus == UiStatus.success){
      goRouter.pushNamed(RouteConstants.medicalColleges);
    }else{
      errorMessage(message);
    }
  }

  Future<void> _fetchMedicalCollege() async{
    try{
      uiStatus = UiStatus.loading;
      var response = await _medicalCollegeRepository.fetchMedicalCollege(1);
      medicalColleges.add(response);
      uiStatus = UiStatus.success;
    }on Failure catch(error){
      uiStatus = UiStatus.error;
      message = error.message;
      debugPrint('Error on fetch medical college: $message');
    }catch(error){
      uiStatus = UiStatus.error;
      message = 'Something went wrong.Please try again';
      debugPrint('Error on fetch medical college: $error');
    }
  }

  ScrollController scrollController = ScrollController();

  void onMaxScroll(){
    if(scrollController.position.pixels == scrollController.position.maxScrollExtent){
      _loadMoreCourses();
    }
  }

  Future<void> _loadMoreCourses() async{
    if(medicalColleges.first.pagination!.hasNext! == true){
      try{
        moreStatus = UiStatus.loading;
        notifyListeners();
        var response = await _medicalCollegeRepository.fetchMedicalCollege(medicalColleges.first.pagination!.currentPage! + 1);
        for(var data in response.colleges!){
          medicalColleges.first.colleges!.add(data);
        }
        medicalColleges.first.pagination = response.pagination;
        moreStatus = UiStatus.success;
      }on Failure catch(error){
        moreStatus = UiStatus.error;
        debugPrint('Error on fetch course: $error');
      }catch(error){
        moreStatus = UiStatus.error;
        debugPrint('Error on fetch course: ${error.toString()}');
      }
      notifyListeners();
    }
  }

  void clear(){
    uiStatus = UiStatus.initial;
    moreStatus = UiStatus.initial;
    message = '';
    medicalColleges.clear();
  }

}