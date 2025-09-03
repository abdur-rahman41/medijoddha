import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/images/app_images.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';

class MnemonicsResultBody extends StatelessWidget {
  const MnemonicsResultBody({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    return Expanded(
      child: Container(
        width: width,
        padding: EdgeInsets.symmetric(horizontal: width * 0.03),
        margin: EdgeInsets.symmetric(horizontal: width * 0.05,vertical: height * 0.02),
        decoration: BoxDecoration(
          color: const Color.fromRGBO(238, 245, 255, 1),
          borderRadius: BorderRadius.circular(scaleFactor * 5),
          boxShadow: const [
            BoxShadow(
              color: Color.fromRGBO(57, 113, 193, 0.25),
              blurRadius: 3,
              spreadRadius: 0,
            )
          ]
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: height * 0.02),
              CustomText(text: 'SSC-Biology ( Note )', color: AppColor.primaryColor, fontSize: 18, fontWeight: FontWeight.w600),
              SizedBox(height: height * 0.01),
              CustomText(text: 'Chapter One- Introduction', color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w600),
              SizedBox(height: height * 0.01),
              CustomText(text: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nam dignissim ante sit amet nisi porta mollis. ', color: AppColor.textColor, fontSize: 13, fontWeight: FontWeight.w400),
              SizedBox(height: height * 0.02),
              Image.asset(AppImages.heart,width: width),
              SizedBox(height: height * 0.02),
              CustomText(text: 'Description', color: AppColor.textColor, fontSize: 16, fontWeight: FontWeight.w500),
              SizedBox(height: height * 0.01),
              CustomText(text: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nam dignissim ante sit amet nisi porta mollis. \n\nNullam congue elit a eros fermentum convallis. Sed luctus, libero eu luctus porta, lacus libero luctus lectus, sit amet rhoncus nibh magna sed enim. \n\nVestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia curae; Vestibulum sed nulla in mi mollis maximus ac at orci. Sed porttitor, \n\nleo sit amet gravida facilisis, odio dolor aliquet eros, vitae fermentum augue massa sed ipsum. \n\nIn hac habitasse platea dictumst. Aliquam dignissim semper lorem eget ullamcorper.\n\nSuspendisse tempor quis nibh vel egestas. In hac habitasse platea dictumst. In hac habitasse platea dictumst. \n\nMorbi a rutrum mi. Aenean facilisis luctus sodales.', color: AppColor.boxText, fontSize: 14, fontWeight: FontWeight.w400),
              SizedBox(height: height * 0.02),
            ],
          ),
        ),
      )
    );
  }
}