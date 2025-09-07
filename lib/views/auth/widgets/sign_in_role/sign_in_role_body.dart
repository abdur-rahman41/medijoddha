import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/button/primary_button.dart';
import 'package:medijoddha/reusable/drop_down/custom_drop_down.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';

class SignInRoleBody extends StatelessWidget {
  const SignInRoleBody({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: width * 0.05),
      child: Column(
        children: [
          SizedBox(height: height * 0.05),
          CustomDropDown(dropDownItem: const ['Student','Teacher'], hintText: 'Select Now', title: 'Select Now', initialValue: 'Student', onChanged: (value){}),
          SizedBox(height: height * 0.02),
          Align(
            alignment: Alignment.centerRight,
            child: GestureDetector(
              onTap: (){
                GoRouter.of(context).pushNamed(RouteConstants.sendOtp);
              },
              child: CustomText(text: 'Forgot Password?', color: AppColor.primaryColor, fontSize: 16, fontWeight: FontWeight.w700),
            ),
          ),
          SizedBox(height: height * 0.1),
          PrimaryButton(
            onPressed: (){
              GoRouter.of(context).pushNamed(RouteConstants.signIn);
            }, 
            title: 'Sign In',
          ),
          SizedBox(height: height * 0.1),
          GestureDetector(
            onTap: (){
              GoRouter.of(context).pushNamed(RouteConstants.signUp);
            },
            child: Wrap(
              children: [
                CustomText(text: 'Don’t have an account? ', color: AppColor.boxText, fontSize: 16, fontWeight: FontWeight.w700),
                CustomText(text: 'Sign Up', color: AppColor.primaryColor, fontSize: 16, fontWeight: FontWeight.w700),
              ],
            ),
          ),
          SizedBox(height: height * 0.02),
        ],
      ),
    );
  }
}