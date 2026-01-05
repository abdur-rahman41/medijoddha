import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/reusable/text_field.dart/custom_number_text_field.dart';
import 'package:medijoddha/view_models/exam/exam_view_model.dart';
import 'package:provider/provider.dart';

examModeDialog(BuildContext context, VoidCallback onPressed){
  double height = Screen.screenHeight(context);
  double width = Screen.screenWidth(context);
  double scaleFactor = width/Screen.designWidth;
  return showDialog(
    context: context, 
    builder: (context) {
      return Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          width: width,
          color: Colors.white,
          padding: EdgeInsets.symmetric(horizontal: width * 0.05,vertical: height * 0.02),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(text: "MediJoddha", color: AppColor.primaryColor, fontSize: 16, fontWeight: FontWeight.w600),
              SizedBox(height: height * 0.03),
              Consumer<ExamViewModel>(
                builder: (context, examViewModel, child) {
                  return CustomNumberTextField(controller: examViewModel.questionNumber, hintText: 'number of question you want to practice', title: 'Question Number');
                },
              ),
              SizedBox(height: height * 0.02),
              CustomText(text: "Please Select Exam Mode", color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w600),
              SizedBox(height: height * 0.01),
              Row(
                children: [
                  Consumer<ExamViewModel>(
                    builder: (context, examViewModel, child) {
                      return Radio(
                        value: 'Exam', 
                        groupValue: examViewModel.selectedItem, 
                        activeColor: AppColor.primaryColor,
                        onChanged: (value) {
                          examViewModel.selectItem(value!);
                        },
                      );
                    },
                  ),
                  SizedBox(width: width * 0.03),
                  Expanded(
                    child: CustomText(text: 'Exam Mode', color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w400),
                  ),
                ],
              ),
              Row(
                children: [
                 Consumer<ExamViewModel>(
                    builder: (context, examViewModel, child) {
                      return Radio(
                        value: 'Read', 
                        groupValue: examViewModel.selectedItem, 
                        activeColor: AppColor.primaryColor,
                        onChanged: (value) {
                          examViewModel.selectItem(value!);
                        },
                      );
                    },
                  ),
                  SizedBox(width: width * 0.03),
                  Expanded(
                    child: CustomText(text: 'Read Mode', color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w400),
                  ),
                ],
              ),
              Align(
                alignment: Alignment.centerRight,
                child: GestureDetector(
                  onTap: onPressed,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: width* 0.07,vertical: height * 0.01),
                    decoration: BoxDecoration(
                      color: AppColor.primaryColor,
                      borderRadius: BorderRadius.circular(scaleFactor * 5),
                    ),
                    child: const CustomText(text: 'Next', color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}