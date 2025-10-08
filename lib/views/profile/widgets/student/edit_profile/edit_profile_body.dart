import 'package:flutter/material.dart';
import 'package:medijoddha/model/profile/student_profile_edit_model.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/button/primary_button.dart';
import 'package:medijoddha/reusable/drop_down/custom_drop_down.dart';
import 'package:medijoddha/reusable/text_field.dart/custom_number_text_field.dart';
import 'package:medijoddha/reusable/text_field.dart/custom_text_field.dart';
import 'package:medijoddha/view_models/profile/student_profile_edit_view_model.dart';
import 'package:medijoddha/view_models/profile/student_profile_view_model.dart';
import 'package:provider/provider.dart';

class EditProfileBody extends StatefulWidget {
  const EditProfileBody({super.key});

  @override
  State<EditProfileBody> createState() => _EditProfileBodyState();
}

class _EditProfileBodyState extends State<EditProfileBody> {

  StudentProfileViewModel? studentProfileViewModel;
  StudentProfileEditViewModel? studentProfileEditViewModel;

  final fullName = TextEditingController();
  final institutetype = TextEditingController();
  final institutionName = TextEditingController();
  final className = TextEditingController();
  final year = TextEditingController();
  final admissiontype = TextEditingController();
  final email = TextEditingController();

  @override
  void didChangeDependencies() {
    studentProfileViewModel = Provider.of<StudentProfileViewModel>(context,listen: false);
    studentProfileEditViewModel = Provider.of<StudentProfileEditViewModel>(context,listen: false);
    super.didChangeDependencies();
  }

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_){
      fullName.text = studentProfileViewModel!.profile.first.user!.fullName ?? '';
      institutetype.text = studentProfileViewModel!.profile.first.user!.institutionType ?? '';
      institutionName.text = studentProfileViewModel!.profile.first.user!.institutionName ?? '';
      className.text = studentProfileViewModel!.profile.first.user!.className ?? '';
      year.text = (studentProfileViewModel!.profile.first.user!.year ?? '').toString();
      admissiontype.text = studentProfileViewModel!.profile.first.user!.admissionType ?? '';
      email.text = studentProfileViewModel!.profile.first.user!.email ?? '';
    });
    super.initState();
  }

  @override
  void dispose() {
    fullName.dispose();
    institutetype.dispose();
    institutionName.dispose();
    className.dispose();
    year.dispose();
    admissiontype.dispose();
    email.dispose();
    super.dispose();
    studentProfileEditViewModel!.clear();
  }
  
  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    return Column(
      children: [
        SizedBox(height: height * 0.02),
        CustomTextField(controller: fullName, hintText: 'Full Name', title: 'Full Name'),
        SizedBox(height: height * 0.02),
        CustomDropDown(dropDownItem: const ['School','College','University','Admission'], hintText: 'Institution Type', title: 'Institution Type', initialValue: '', onChanged: (value){
          institutetype.text = value!;
        }),
        SizedBox(height: height * 0.02),
        CustomTextField(controller: institutionName, hintText: 'Institute Name', title: 'Institute Name'),
        SizedBox(height: height * 0.02),
        CustomTextField(controller: className, hintText: 'Class', title: 'Class'),
        SizedBox(height: height * 0.02),
        CustomNumberTextField(controller: year, hintText: 'Year', title: 'Year'),
        SizedBox(height: height * 0.02),
        CustomDropDown(dropDownItem: const ['University','Engineering','Medical'], hintText: 'Admission Type', title: 'Admission Type', initialValue: '', onChanged: (value){
          admissiontype.text = value!;
        }),
        SizedBox(height: height * 0.02),
        CustomTextField(controller: email, hintText: 'Email', title: 'Email'),
        SizedBox(height: height * 0.02),
        PrimaryButton(
          onPressed: () {
            StudentProfileEditModel studentProfileEditModel = StudentProfileEditModel(
              fullName: fullName.text, 
              mobileNumber: studentProfileViewModel!.profile.first.user!.mobileNumber.toString(),
              institutetype: institutetype.text, 
              institutionName: institutionName.text, 
              className: className.text, 
              year: year.text, 
              admissiontype: admissiontype.text,
              email: email.text,
              avatar: studentProfileEditViewModel!.avatar.pickedImage,
            );
            studentProfileEditViewModel!.editProfileOnPressed(context,studentProfileEditModel);
          }, 
          title: 'Save',
        ),
        SizedBox(height: height * 0.02),
      ],
    );
  }
}