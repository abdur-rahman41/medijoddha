import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/button/primary_button.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/reusable/text_field.dart/custom_number_text_field.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/view_models/reset_password/send_otp_view_model.dart';
import 'package:medijoddha/view_models/reset_password/verify_otp_view_model.dart';
import 'package:provider/provider.dart';

class SendOtp extends StatefulWidget {
  const SendOtp({super.key});

  @override
  State<SendOtp> createState() => _SendOtpState();
}

class _SendOtpState extends State<SendOtp> { 

  VerifyOtpViewModel? verifyOtpViewModel;
  SendOtpViewModel? sendOtpViewModel;

  @override
  void didChangeDependencies() {
    sendOtpViewModel = Provider.of<SendOtpViewModel>(context,listen: false);
    verifyOtpViewModel = Provider.of<VerifyOtpViewModel>(context,listen: false);
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    sendOtpViewModel!.clear();
    verifyOtpViewModel!.clear();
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
                    SizedBox(height: height * 0.1),
                    CustomText(text: 'Send OTP', color: AppColor.textColor, fontSize: 20, fontWeight: FontWeight.w600),
                    SizedBox(height: height * 0.02),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                      child: CustomText(text: 'Enter your registered mobile number.So that we can send otp for reset your password.', color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w400,textAlign: TextAlign.center),
                    ),
                    SizedBox(height: height * 0.1),
                    CustomNumberTextField(controller: sendOtpViewModel!.mobileNumber, hintText: 'Mobile Number', title: 'Mobile Number'),
                    SizedBox(height: height * 0.1),
                    PrimaryButton(
                      onPressed: (){
                        verifyOtpViewModel!.mobileNumber = sendOtpViewModel!.mobileNumber.text;
                        sendOtpViewModel!.sendOtpOnPressed(context);
                      }, 
                      title: 'Send',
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