import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/button/primary_button.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/reusable/text_field.dart/custom_number_text_field.dart';
import 'package:medijoddha/reusable/text_field.dart/custom_text_field.dart';
import 'package:medijoddha/reusable/text_field.dart/password_text_field.dart';
import 'package:medijoddha/view_models/auth/student/student_sign_up_view_model.dart';
import 'package:provider/provider.dart';

class SignUpBody extends StatefulWidget {
  const SignUpBody({super.key});

  @override
  State<SignUpBody> createState() => _SignUpBodyState();
}

class _SignUpBodyState extends State<SignUpBody> {

  StudentSignUpViewModel? studentSignUpViewModel;
  final fullName = TextEditingController();
  final mobileNumber = TextEditingController();
  final password = TextEditingController();

  @override
  void didChangeDependencies() {
    studentSignUpViewModel = Provider.of<StudentSignUpViewModel>(context,listen: false);
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    fullName.dispose();
    mobileNumber.dispose();
    password.dispose();
    studentSignUpViewModel!.clear();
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
          CustomTextField(controller: fullName, hintText: 'Full Name', title: 'Full Name'),
          // SizedBox(height: height * 0.02),
          // CustomDropDown(dropDownItem: const ['Dhaka College','Ideal College'], hintText: 'Institution', title: 'College/School/Admission', initialValue: '', onChanged: (value){}),
          // SizedBox(height: height * 0.02),
          // CustomTextField(controller: TextEditingController(), hintText: 'School Name', title: 'School Name'),
          // SizedBox(height: height * 0.02),
          // CustomDropDown(dropDownItem: const ['10','9','8','7','6'], hintText: 'Select Class', title: 'Select Class', initialValue: '', onChanged: (value){}),
          SizedBox(height: height * 0.02),
          CustomNumberTextField(controller: mobileNumber, hintText: 'Mobile Number', title: 'Mobile Number'),
          SizedBox(height: height * 0.02),
          PasswordTextField(controller: password, hintText: 'Password', title: 'Password'),
          // SizedBox(height: height * 0.02),
          // MultilineCustomTextField(controller: TextEditingController(), hintText: 'How do you know about us', title: 'How do you know about us'),
          SizedBox(height: height * 0.1),
          PrimaryButton(
            onPressed: (){
              studentSignUpViewModel!.studentSignUpOnPressed(context,fullName.text,mobileNumber.text,password.text);
            }, 
            title: 'Sign Up',
          ),
          SizedBox(height: height * 0.05),
          GestureDetector(
            onTap: (){
              GoRouter.of(context).pushNamed(RouteConstants.signIn);
            },
            child: Wrap(
              children: [
                CustomText(text: 'Already have an account? ', color: AppColor.boxText, fontSize: 16, fontWeight: FontWeight.w700),
                CustomText(text: 'Sign In', color: AppColor.primaryColor, fontSize: 16, fontWeight: FontWeight.w700),
              ],
            ),
          ),
          SizedBox(height: height * 0.02),
        ],
      ),
    );
  }
}