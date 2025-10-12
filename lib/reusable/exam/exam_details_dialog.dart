import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';

examDetailsDialog(BuildContext context){
  double height = Screen.screenHeight(context);
  double width = Screen.screenWidth(context);
  double scaleFactor = width/Screen.designWidth;
  return showDialog(
    context: context, 
    builder: (context) {
      return Dialog(
        insetPadding: EdgeInsets.symmetric(horizontal: width * 0.05,vertical: height * 0.02),
        backgroundColor: Colors.transparent,
        child: Container(
          width: width,
          constraints: BoxConstraints(maxHeight: height),
          color: Colors.white,
          padding: EdgeInsets.symmetric(horizontal: width * 0.05,vertical: height * 0.02),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomText(text: 'MJ', color: AppColor.primaryColor, fontSize: 14, fontWeight: FontWeight.w600),
                  CustomText(text: 'Explanation', color: AppColor.textColor, fontSize: 16, fontWeight: FontWeight.w600),
                  GestureDetector(
                    onTap: (){
                      Navigator.pop(context);
                    },
                    child: Icon(Icons.clear,size: scaleFactor * 20,color: AppColor.textColor),
                  ),
                ],
              ),
              SizedBox(height: height * 0.02),
              Flexible(
                child: SingleChildScrollView(
                  child: CustomText(text: 'In a database context, "long text" fields can hold thousands of characters, support rich text formatting, and store information like notes or descriptions.\n\nIn the context of text messaging, it requires a service that can handle messages exceeding the 160-character limit of a standard SMS.\n\nIn a database context, "long text" fields can hold thousands of characters, support rich text formatting, and store information like notes or descriptions.\n\nIn the context of text messaging, it requires a service that can handle messages exceeding the 160-character limit of a standard SMS.', color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w400),
                ),
              ),
              SizedBox(height: height * 0.02),
              Row(
                children: [
                  Expanded(
                    child: CustomText(text: 'Source verified by MediJoddha app', color: AppColor.textColor, fontSize: 12, fontWeight: FontWeight.w700),
                  ),
                  SizedBox(width: width * 0.03),
                  GestureDetector(
                    onTap: (){
                      Navigator.pop(context);
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: width * 0.05,vertical: height * 0.005),
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(scaleFactor * 8),
                      ),
                      child: CustomText(text: 'Ok', color: AppColor.textColor, fontSize: 12, fontWeight: FontWeight.w400),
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