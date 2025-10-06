import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/model/mnemonics/mnemonics_model.dart';
import 'package:medijoddha/repository/mnemonics/mnemonics_repository.dart';
import 'package:medijoddha/reusable/widgets/error_message.dart';
import 'package:medijoddha/reusable/widgets/main_loading.dart';

class MnemonicsViewModel extends ChangeNotifier{
  
  List<MnemonicsModel> mnemonics = <MnemonicsModel>[];
  UiStatus uiStatus = UiStatus.initial;
  String message = '';
  final _mnemonicsRepository = MnemonicsRepository();

  Future<void> mnemonicsOnPressed(BuildContext context,int id,String url) async{
    final navigator = Navigator.of(context);
    final goRouter = GoRouter.of(context);
    mainLoading(context);
    await _fetchMnemonics(url,id);
    navigator.pop();
    if(uiStatus == UiStatus.success){
      goRouter.pushNamed(RouteConstants.mnemonicsResult);
    }else{
      errorMessage(message);
    }
  }

  Future<void> _fetchMnemonics(String url,int id) async{
    try{
      uiStatus = UiStatus.loading;
      notifyListeners();
      var response = await _mnemonicsRepository.fetchMnemonics(url,id);
      mnemonics.clear();
      mnemonics.add(response);
      uiStatus = UiStatus.success;
    }on Failure catch(error){
      uiStatus = UiStatus.error;
      message = error.message;
      debugPrint('Error on fetch mnemonics: $message');
    }catch(error){
      uiStatus = UiStatus.error;
      message = error.toString();
      debugPrint('Error on fetch mnemonics: $error');
    }
    notifyListeners();
  }

  void clear(){
    uiStatus = UiStatus.initial;
    message = '';
    mnemonics.clear();
  }
}