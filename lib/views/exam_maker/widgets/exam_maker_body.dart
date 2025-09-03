import 'package:flutter/material.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/button/primary_button.dart';
import 'package:medijoddha/reusable/drop_down/shadow_drop_down.dart';
import 'package:medijoddha/reusable/text_field.dart/shadow_number_text_field.dart';

class ExamMakerBody extends StatelessWidget {
  const ExamMakerBody({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    return Expanded(
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.05),
          child: Column(
            children: [
              SizedBox(height: height * 0.02),
              ShadowDropDown(dropDownItem: const ['Random Question','Static Question'], hintText: 'Select Question Type', title: 'Select Question Type', initialValue: '', onChanged: (value){}),
              SizedBox(height: height * 0.02),
              ShadowDropDown(dropDownItem: const ['Biology','Chemistry','Bangla','English'], hintText: 'Select Subject', title: 'Select Subject', initialValue: '', onChanged: (value){}),
              SizedBox(height: height * 0.02),
              ShadowNumberTextField(controller: TextEditingController(), hintText: 'Number Of Question', title: 'Number Of Question'),
              SizedBox(height: height * 0.02),
              ShadowNumberTextField(controller: TextEditingController(), hintText: 'Exam Type(minute)', title: 'Exam Type(minute)'),
              SizedBox(height: height * 0.1),
              PrimaryButton(
                onPressed: () {
                  
                }, 
                title: 'Start Exam',
              ),
            ],
          ),
        ),
      )
    );
  }
}