import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/images/app_images.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/button/primary_button.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/reusable/widgets/app_logo.dart';

class PremiumProgramBuySuccessful extends StatelessWidget {
  const PremiumProgramBuySuccessful({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: width * 0.05),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: height * 0.1),
            const AppLogo(fontSize: 27),
            SizedBox(height: height * 0.02),
            Center(child: Image.asset(AppImages.registrationSuccess,width: width * 0.7)),
            SizedBox(height: height * 0.05),
            CustomText(text: 'Congratulations! Now you can\nenjoy the premium section.\nThank you', color: AppColor.primaryColor, fontSize: 16, fontWeight: FontWeight.w600,textAlign: TextAlign.center),
            SizedBox(height: height * 0.02),
            CustomText(text: 'Sed sodales id justo eu ultrices. Phasellus volutpat lacus urna, vel sollicitudin enim aliquam quis. Nulla vel ipsum ut augue auctor viverra. ipsum ut augue auctor viverra.', color: AppColor.boxText, fontSize: 14, fontWeight: FontWeight.w400,textAlign: TextAlign.center),
            SizedBox(height: height * 0.05),
            PrimaryButton(
              onPressed: (){
                GoRouter.of(context).pushNamed(RouteConstants.rootpage);
              }, 
              title: 'Go To Home',
            ),
            SizedBox(height: height * 0.02),
          ],
        ),
      ),
    );
  }
}