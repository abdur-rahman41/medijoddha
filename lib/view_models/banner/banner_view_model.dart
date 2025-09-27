import 'package:flutter/material.dart';
import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/model/banner/banner_model.dart';
import 'package:medijoddha/repository/banner/banner_repository.dart';

class BannerViewModel extends ChangeNotifier{

  List<BannerModel> banners = <BannerModel>[];
  UiStatus uiStatus = UiStatus.initial;
  String message = '';
  final _bannerRepository = BannerRepository();

  Future<void> fetchBanners() async{
    try{
      uiStatus = UiStatus.loading;
      notifyListeners();
      var response = await _bannerRepository.fetchBanners();
      banners.add(response);
      uiStatus = UiStatus.success;
    }on Failure catch(error){
      uiStatus = UiStatus.error;
      message = error.message;
      debugPrint('Error on fetch banners: $message');
    }catch(error){
      uiStatus = UiStatus.error;
      message = error.toString();
      debugPrint('Error on fetch banners: $error');
    }
    notifyListeners();
  }
  
}