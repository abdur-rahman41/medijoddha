import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/model/reference_book/reference_book_model.dart';
import 'package:medijoddha/repository/reference_book/reference_book_repository.dart';
import 'package:medijoddha/reusable/widgets/error_message.dart';
import 'package:medijoddha/reusable/widgets/main_loading.dart';

class ReferenceBookViewModel extends ChangeNotifier{

  List<ReferenceBookModel> referenceBook = <ReferenceBookModel>[];
  UiStatus uiStatus = UiStatus.initial;
  String message = '';
  final _referenceBookRepository = ReferenceBookRepository();

  Future<void> referenceBookOnPressed(BuildContext context, int subjectId) async{
    final navigator = Navigator.of(context);
    final goRouter = GoRouter.of(context);
    mainLoading(context);
    await fetchreferenceBook(subjectId);
    navigator.pop();
    if(uiStatus == UiStatus.success){
      goRouter.pushNamed(RouteConstants.referenceBook);
    }else{
      errorMessage(message);
    }
  }

  Future<void> fetchreferenceBook(int subjectId) async{
    try{
      uiStatus = UiStatus.loading;
      notifyListeners();
      var response = await _referenceBookRepository.fetchReferenceBook(subjectId);
      referenceBook.clear();
      referenceBook.add(response);
      uiStatus = UiStatus.success;
    }on Failure catch(error){
      uiStatus = UiStatus.error;
      message = error.message;
      debugPrint('Error on fetch reference book: $message');
    }catch(error){
      uiStatus = UiStatus.error;
      message = 'Not Found';
      debugPrint('Error on fetch reference book: $message');
    }
    notifyListeners();
  }

  void clear(){
    uiStatus = UiStatus.initial;
    message = '';
    referenceBook.clear();
  }
}