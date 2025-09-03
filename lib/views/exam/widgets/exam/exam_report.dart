import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/button/secondary_button.dart';
import 'package:medijoddha/reusable/button/transparent_button.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';

examReport(BuildContext context){
  double height = Screen.screenHeight(context);
  double width = Screen.screenWidth(context);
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
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Center(child: CustomText(text: 'Warning!', color: AppColor.primaryColor, fontSize: 18, fontWeight: FontWeight.w500)),
              SizedBox(height: height * 0.02),
              CustomText(text: 'Total Questions: 50', color: AppColor.textColor, fontSize: 16, fontWeight: FontWeight.w500),
              SizedBox(height: height * 0.005),
              CustomText(text: 'You answered: 48', color: AppColor.textColor, fontSize: 16, fontWeight: FontWeight.w500),
              SizedBox(height: height * 0.005),
              const CustomText(text: 'Skipped: 2', color: Color.fromRGBO(205, 48, 48, 1), fontSize: 16, fontWeight: FontWeight.w500),
              SizedBox(height: height * 0.005),
              CustomText(text: 'Do you want to submit?', color: AppColor.textColor, fontSize: 16, fontWeight: FontWeight.w500),
              SizedBox(height: height * 0.02),
              Row(
                children: [
                  Expanded(
                    child: TransparentButton(
                      onPressed: (){
                        Navigator.pop(context);
                      }, 
                      title: 'Cancel'
                    ),
                  ),
                  SizedBox(width: width * 0.05),
                  Expanded(
                    child: SecondaryButton(
                      onPressed: (){
                        GoRouter.of(context).pushNamed(RouteConstants.examSuccessful);
                      }, 
                      title: 'Yes',
                      fontSize: 16,
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      );
    },
  );
}