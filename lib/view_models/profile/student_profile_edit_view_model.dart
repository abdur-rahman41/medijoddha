import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/model/profile/student_profile_edit_model.dart';
import 'package:medijoddha/repository/profile/student_profile_edit_repository.dart';
import 'package:medijoddha/resources/service/image_picker_service.dart';
import 'package:medijoddha/reusable/widgets/error_message.dart';
import 'package:medijoddha/reusable/widgets/main_loading.dart';
import 'package:medijoddha/reusable/widgets/success_message.dart';
import 'package:medijoddha/view_models/profile/student_profile_view_model.dart';
import 'package:provider/provider.dart';

class StudentProfileEditViewModel extends ChangeNotifier{

  UiStatus uiStatus = UiStatus.initial;
  String message = '';
  final avatar = ImagePickerService();
  bool isAvatarPicked = false;
  final _studentProfileEditRepository = StudentProfileEditRepository();

  void pickImage(){
    avatar.pickImageFromGallery();
    if(avatar.pickedImage != null){
      isAvatarPicked = true;
      notifyListeners();
    }
  }

  Future<void> editProfileOnPressed(BuildContext context,StudentProfileEditModel studentProfileEditModel) async{
    final navigator = Navigator.of(context);
    final goRouter = GoRouter.of(context);
    final studentProfileViewModel = Provider.of<StudentProfileViewModel>(context,listen: false);
    mainLoading(context);
    await _editProfile(studentProfileEditModel);
    if(uiStatus == UiStatus.success){
      await studentProfileViewModel.fetchStudentProfile();
      navigator.pop();
      goRouter.goNamed(RouteConstants.rootpage);
      successMessage(message);
    }else{
      navigator.pop();
      errorMessage(message);
    }
  }

  Future<void> _editProfile(StudentProfileEditModel studentProfileEditModel) async{
    try{
      uiStatus = UiStatus.loading;
      var response = await _studentProfileEditRepository.editProfile(studentProfileEditModel);
      message = response.message.toString();
      uiStatus = UiStatus.success;
    }on Failure catch(error){
      uiStatus = UiStatus.error;
      message = error.message;
      debugPrint('Error on edit profile: $message');
    }catch(error){
      uiStatus = UiStatus.error;
      message = 'Something went wrong.Please try again';
      debugPrint('Error on edit profile: $error');
    }
  }

  void clear(){
    uiStatus = UiStatus.initial;
    message = '';
    avatar.pickedImage = null;
    isAvatarPicked = false;
  }

}