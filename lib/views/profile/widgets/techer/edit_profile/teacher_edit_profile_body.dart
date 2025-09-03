import 'package:flutter/material.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/button/primary_button.dart';
import 'package:medijoddha/reusable/drop_down/custom_drop_down.dart';
import 'package:medijoddha/reusable/text_field.dart/custom_number_text_field.dart';
import 'package:medijoddha/reusable/text_field.dart/custom_text_field.dart';

class TeacherEditProfileBody extends StatelessWidget {
  const TeacherEditProfileBody({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    return Column(
      children: [
        SizedBox(height: height * 0.02),
        CustomTextField(controller: TextEditingController(), hintText: 'Full Name', title: 'Full Name'),
        SizedBox(height: height * 0.02),
        CustomDropDown(dropDownItem: const ['Mirpur School','Dhanmondi College'], hintText: 'College/School/Admission', title: 'College/School/Admission', initialValue: '', onChanged: (value){}),
        SizedBox(height: height * 0.02),
        CustomTextField(controller: TextEditingController(), hintText: 'School', title: 'School'),
        SizedBox(height: height * 0.02),
        CustomTextField(controller: TextEditingController(), hintText: 'Class', title: 'Class'),
        SizedBox(height: height * 0.02),
        CustomNumberTextField(controller: TextEditingController(), hintText: 'Mobile Number', title: 'Mobile Number'),
        SizedBox(height: height * 0.02),
        CustomTextField(controller: TextEditingController(), hintText: 'Email', title: 'Email'),
        SizedBox(height: height * 0.02),
        PrimaryButton(
          onPressed: () {
            
          }, 
          title: 'Save',
        ),
        SizedBox(height: height * 0.02),
      ],
    );
  }
}