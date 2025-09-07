import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/button/primary_button.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/reusable/text_field.dart/custom_otp_field.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/view_models/reset_password/send_otp_view_model.dart';
import 'package:medijoddha/view_models/reset_password/verify_otp_view_model.dart';
import 'package:provider/provider.dart';

class VerifyOtp extends StatelessWidget {
  const VerifyOtp({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    final verifyOtpViewModel = Provider.of<VerifyOtpViewModel>(context,listen: false);
    final sendOtpViewModel = Provider.of<SendOtpViewModel>(context,listen: false);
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
                    SizedBox(height: height * 0.05),
                    CustomText(text: 'Verify Your\nMobile Number', color: AppColor.textColor, fontSize: 20, fontWeight: FontWeight.w600,textAlign: TextAlign.center),
                    SizedBox(height: height * 0.02),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: width * 0.18),
                      child: const CustomText(text: 'Enter the verification code that has been sent to your mobile number', color: Color.fromRGBO(121, 120, 120, 1), fontSize: 12, fontWeight: FontWeight.w400, textAlign: TextAlign.center),
                    ),
                    SizedBox(height: height * 0.07),
                    CustomOtpField(otpData: verifyOtpViewModel.otpData),
                    SizedBox(height: height * 0.05),
                    CustomText(text: "Didn't recieve any code?", color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w400),
                    SizedBox(height: height * 0.01),
                    GestureDetector(
                      onTap: (){
                        sendOtpViewModel.sendOtpOnPressed(context);
                      },
                      child: const CustomText(text: 'RESEND NEW CODE', color: Colors.pink, fontSize: 14, fontWeight: FontWeight.w600),
                    ),
                    SizedBox(height: height * 0.05),
                    PrimaryButton(
                      onPressed: (){
                        verifyOtpViewModel.verifyOtpOnPressed(context);
                      }, 
                      title: 'Verify',
                    ),
                    SizedBox(height: height * 0.05),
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