import 'package:flutter/material.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/button/primary_button.dart';
import 'package:medijoddha/reusable/text_field.dart/password_text_field.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/view_models/reset_password/reset_password_view_model.dart';
import 'package:provider/provider.dart';

class ResetPassword extends StatefulWidget {
  const ResetPassword({super.key});

  @override
  State<ResetPassword> createState() => _ResetPasswordState();
}

class _ResetPasswordState extends State<ResetPassword> {

  ResetPasswordViewModel? resetPasswordViewModel;

  @override
  void didChangeDependencies() {
    resetPasswordViewModel = Provider.of<ResetPasswordViewModel>(context,listen: false);
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    resetPasswordViewModel!.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    return Scaffold(
      body: Column(
        children: [
          const CustomTop(title: 'Reset Password'),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                child: Column(
                  children: [
                    PasswordTextField(controller: resetPasswordViewModel!.password, hintText: 'New Password', title: 'New Password'),
                    SizedBox(height: height * 0.02),
                    PasswordTextField(controller: resetPasswordViewModel!.confirmPassword, hintText: 'Confirm Password', title: 'Confirm Password'),
                    SizedBox(height: height * 0.1),
                    PrimaryButton(
                      onPressed: (){
                        resetPasswordViewModel!.resetPasswordOnPressed(context);
                      }, 
                      title: 'Change Password',
                    ),
                  ],
                ),
              ),
            )
          ),
        ],
      ),
    );
  }
}