import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/reusable/widgets/app_logo.dart';

class SignInRoleTop extends StatelessWidget {
  const SignInRoleTop({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: width * 0.05),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: height * 0.1),
          const AppLogo(fontSize: 27),
          SizedBox(height: height * 0.02),
          Center(
            child: Wrap(
              alignment: WrapAlignment.center,
              children: [
                CustomText(text: 'Welcome to ', color: AppColor.textColor, fontSize: 13, fontWeight: FontWeight.w600),
                CustomText(text: 'Mediযোদ্ধা ', color: AppColor.primaryColor, fontSize: 13, fontWeight: FontWeight.w600),
                CustomText(text: 'App!', color: AppColor.primaryColor, fontSize: 13, fontWeight: FontWeight.w600),
              ],
            ),
          ),
          SizedBox(height: height * 0.02),
          CustomText(text: 'Sign In', color: AppColor.textColor, fontSize: 18, fontWeight: FontWeight.w500),
          SizedBox(height: height * 0.04),
          const CustomText(text: 'Sign In as a Teacher/Student', color: Color.fromRGBO(134, 135, 135, 1), fontSize: 16, fontWeight: FontWeight.w600)
        ],
      ),
    );
  }
}