import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/button/primary_button.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/reusable/text_field.dart/custom_number_text_field.dart';
import 'package:medijoddha/reusable/text_field.dart/password_text_field.dart';
import 'package:medijoddha/view_models/auth/student/student_sign_in_view_model.dart';
import 'package:provider/provider.dart';

class SignInBody extends StatefulWidget {
  const SignInBody({super.key});

  @override
  State<SignInBody> createState() => _SignInBodyState();
}

class _SignInBodyState extends State<SignInBody> {

  StudentSignInViewModel? studentSignInViewModel;
  final mobileNumber = TextEditingController();
  final password = TextEditingController();

  @override
  void didChangeDependencies() {
    studentSignInViewModel = Provider.of<StudentSignInViewModel>(context,listen: false);
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    mobileNumber.dispose();
    password.dispose();
    studentSignInViewModel!.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: width * 0.05),
      child: Column(
        children: [
          SizedBox(height: height * 0.05),
          CustomNumberTextField(controller: mobileNumber, hintText: 'Mobile Number', title: 'Mobile Number'),
          SizedBox(height: height * 0.02),
          PasswordTextField(controller: password, hintText: 'Password', title: 'Password'),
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
              studentSignInViewModel!.studentSignIn(context,mobileNumber.text,password.text);
              //GoRouter.of(context).pushNamed(RouteConstants.rootpage);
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