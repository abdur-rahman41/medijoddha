import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/model/contact_us/contact_us_model.dart';
import 'package:medijoddha/repository/contact_us/contact_us_repository.dart';
import 'package:medijoddha/reusable/widgets/error_message.dart';
import 'package:medijoddha/reusable/widgets/main_loading.dart';

class ContactUsViewModel extends ChangeNotifier{

  List<ContactUsModel> contacts = <ContactUsModel>[];
  UiStatus uiStatus = UiStatus.initial;
  UiStatus moreStatus = UiStatus.initial;
  String message = '';
  final _contactUsRepository = ContactUsRepository();

  Future<void> contactUsOnPressed(BuildContext context) async{
    final navigator = Navigator.of(context);
    final goRouter = GoRouter.of(context);
    mainLoading(context);
    await fetchchapters();
    navigator.pop();
    if(uiStatus == UiStatus.success){
      goRouter.pushNamed(RouteConstants.contactUs);
    }else{
      errorMessage(message);
    }
  }

  Future<void> fetchchapters() async{
    try{
      uiStatus = UiStatus.loading;
      notifyListeners();
      var response = await _contactUsRepository.fetchContactUs(1);
      contacts.add(response);
      uiStatus = UiStatus.success;
    }on Failure catch(error){
      uiStatus = UiStatus.error;
      message = error.message;
      debugPrint('Error on contact us: $message');
    }catch(error){
      uiStatus = UiStatus.error;
      message = 'Something went wrong.Please try again.';
      debugPrint('Error on contact us: $message');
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
    if(contacts.first.pagination!.hasNext! == true){
      try{
        moreStatus = UiStatus.loading;
        notifyListeners();
        var response = await _contactUsRepository.fetchContactUs(contacts.first.pagination!.currentPage! + 1);
        for(var data in response.contacts!){
          contacts.first.contacts!.add(data);
        }
        contacts.first.pagination = response.pagination;
        moreStatus = UiStatus.success;
      }on Failure catch(error){
        moreStatus = UiStatus.error;
        debugPrint('Error on fetch contacts: $error');
      }catch(error){
        moreStatus = UiStatus.error;
        debugPrint('Error on fetch contatcs: ${error.toString()}');
      }
      notifyListeners();
    }
  }

  void clear(){
    uiStatus = UiStatus.initial;
    moreStatus = UiStatus.initial;
    message = '';
    contacts.clear();
  }
  
}