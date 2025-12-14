import 'package:flutter/material.dart';
import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/model/favourite/favourite_model.dart';
import 'package:medijoddha/repository/favourite/favourite_repository.dart';
import 'package:medijoddha/view_models/profile/student_profile_view_model.dart';
import 'package:provider/provider.dart';

class FavouriteViewModel extends ChangeNotifier{

  List<FavouriteModel> favourites = <FavouriteModel>[];
  Map<int,bool> favouritesMap = <int, bool>{};
  UiStatus uiStatus = UiStatus.initial;
  UiStatus moreStatus = UiStatus.initial;
  String message = '';
  final _favouriteRepository = FavouriteRepository();
  int? userId;

  void setUserId(BuildContext context){
    final studentProfileViewModel = Provider.of<StudentProfileViewModel>(context,listen: false);
    userId = studentProfileViewModel.profile.first.user!.id!;
  }

  Future<void> fetchFavourites() async{
    try{
      uiStatus = UiStatus.loading;
      notifyListeners();
      var response = await _favouriteRepository.fetchFavourites(userId!, 1);
      favourites.clear();
      favouritesMap.clear();
      favourites.add(response);
      for(var data in response.favorites!){
        favouritesMap[data.questionId!] = true;
      }
      uiStatus = UiStatus.success;
    }on Failure catch(error){
      uiStatus = UiStatus.error;
      message = error.message;
      debugPrint('Error on fetch favourites: $message');
    }catch(error){
      uiStatus = UiStatus.error;
      message = 'Something went wrong.Please try again.';
      debugPrint('Error on fetch favourites: $message');
    }
    notifyListeners();
  }

  ScrollController scrollController = ScrollController();

  void onMaxScroll(){
    if(scrollController.position.pixels == scrollController.position.maxScrollExtent){
      if(moreStatus != UiStatus.loading){
        _loadMoreFavourites();
      }
    }
  }

  Future<void> _loadMoreFavourites() async{
    if(favourites.first.pagination!.hasNext! == true){
      try{
        moreStatus = UiStatus.loading;
        notifyListeners();
        var response = await _favouriteRepository.fetchFavourites(userId!, favourites.first.pagination!.currentPage! + 1);
        for(var data in response.favorites!){
          favourites.first.favorites!.add(data);
          favouritesMap[data.questionId!] = true;
        }
        favourites.first.pagination = response.pagination;
        moreStatus = UiStatus.success;
      }on Failure catch(error){
        moreStatus = UiStatus.error;
        debugPrint('Error on fetch favourites: $error');
      }catch(error){
        moreStatus = UiStatus.error;
        debugPrint('Error on fetch favourites: ${error.toString()}');
      }
      notifyListeners();
    }
  }

  void addOrRemove(int questionId){
    
  }

  void clear(){
    uiStatus = UiStatus.initial;
    moreStatus = UiStatus.initial;
    message = '';
    favourites.clear();
  }

}