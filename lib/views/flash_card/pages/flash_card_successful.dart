import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/button/primary_button.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/reusable/widgets/app_logo.dart';

class FlashCardSuccessful extends StatelessWidget {
  const FlashCardSuccessful({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.05),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: height * 0.1),
              const Center(child: AppLogo(fontSize: 27)),
              SizedBox(height: height * 0.05),
              Container(
                padding: EdgeInsets.all(scaleFactor * 10),
                decoration: BoxDecoration(
                  color: AppColor.primaryColor,
                  shape: BoxShape.circle,
                ),
                child: Container(
                  padding: EdgeInsets.all(scaleFactor * 30),
                  decoration: const BoxDecoration(
                    color: Color.fromRGBO(15, 70, 154, 1),
                    shape: BoxShape.circle,
                  ),
                  child: Column(
                    children: [
                      const CustomText(text: 'Your Score', color: Colors.white, fontSize: 18, fontWeight: FontWeight.w600),
                      SizedBox(height: height * 0.01),
                      const CustomText(text: '49/50', color: Colors.white, fontSize: 18, fontWeight: FontWeight.w600),
                    ],
                  ),
                ),
              ),
              SizedBox(height: height * 0.05),
              CustomText(text: 'Congratulations!', color: AppColor.primaryColor, fontSize: 27, fontWeight: FontWeight.w600),
              SizedBox(height: height * 0.01),
              CustomText(text: 'Great job, Soykot Hosen! You\nDid It.', color: AppColor.textColor, fontSize: 18, fontWeight: FontWeight.w500,textAlign: TextAlign.center),
              SizedBox(height: height * 0.02),
              const CustomText(text: 'Correct Answer: Aristotole', color: Color.fromRGBO(35, 112, 5, 1), fontSize: 16, fontWeight: FontWeight.w500),
              SizedBox(height: height * 0.1),
              PrimaryButton(
                onPressed: (){
                  GoRouter.of(context).pushNamed(RouteConstants.rootpage);
                }, 
                title: 'Back To Home'
              ),
            ],
          ),
        ),
      ),
    );
  }
}