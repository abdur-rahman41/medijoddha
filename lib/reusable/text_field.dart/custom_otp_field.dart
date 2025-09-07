import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/data/otp_data.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:pinput/pinput.dart';

class CustomOtpField extends StatelessWidget {
  final OtpData otpData;
  const CustomOtpField({super.key, required this.otpData});

  @override
  Widget build(BuildContext context) {
    //double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    final pinTheme = PinTheme(
      width: width/6,
      height: width * 0.15,
      textStyle: GoogleFonts.poppins(
        fontSize: scaleFactor * 22,
        color: AppColor.textColor,
        fontWeight: FontWeight.w600,
      ),
      decoration: BoxDecoration(
        border: Border.all(color: AppColor.primaryColor),
        borderRadius: BorderRadius.circular(scaleFactor * 7),
      ),
    );
    return Pinput(
      defaultPinTheme: pinTheme,
      focusedPinTheme: pinTheme,
      submittedPinTheme: pinTheme,
      length: 6,
      pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
      showCursor: true,
      onCompleted: (pin) => otpData.otpCode = pin,
    );
  }
}