import 'package:flutter/material.dart';
import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/model/favourite/toggle_favourite_model.dart';
import 'package:medijoddha/repository/favourite/toggle_favourite_repository.dart';
import 'package:medijoddha/reusable/widgets/error_message.dart';
import 'package:medijoddha/reusable/widgets/main_loading.dart';
import 'package:medijoddha/reusable/widgets/success_message.dart';
import 'package:medijoddha/view_models/favourite/favourite_view_model.dart';
import 'package:medijoddha/view_models/profile/student_profile_view_model.dart';
import 'package:provider/provider.dart';

class ToggleFavouriteViewModel extends ChangeNotifier{
  
  UiStatus uiStatus = UiStatus.initial;
  String message = '';
  final _toggleFavouriteRepository = ToggleFavouriteRepository();

  Future<void> toogleFavouriteOnPressed(BuildContext context,int subjectId,int questionId) async{
    final navigator = Navigator.of(context);
    final favouriteViewModel = Provider.of<FavouriteViewModel>(context,listen: false);
    final studentProfileViewModel = Provider.of<StudentProfileViewModel>(context,listen: false);
    mainLoading(context);
    ToggleFavouriteModel toggleFavouriteModel = ToggleFavouriteModel(
      subjectId: subjectId,
      questionId: questionId,
      userId: studentProfileViewModel.profile.first.user!.id,
    );
    await _toggleFavourite(toggleFavouriteModel.toJson());
    if(uiStatus == UiStatus.success){
      await favouriteViewModel.fetchFavourites();
      navigator.pop();
      successMessage(message);
    }else{
      navigator.pop();
      errorMessage(message);
    }
  }


  Future<void> _toggleFavourite(var data) async{
    try{
      uiStatus = UiStatus.loading;
      var response = await _toggleFavouriteRepository.addToFavourite(data);
      message = response.message.toString();
      uiStatus = UiStatus.success;
    }on Failure catch(error){
      uiStatus = UiStatus.error;
      message = error.message.toString();
      debugPrint('Error on toggle favourite: $message');
    }
    catch(error){
      uiStatus = UiStatus.error;
      message = 'Something went wrong.Please try again';
      debugPrint('Error on toggle favourite: $error');
    }
    notifyListeners();
  }

  void clear(){
    message = '';
    uiStatus = UiStatus.initial;
  }
  
}