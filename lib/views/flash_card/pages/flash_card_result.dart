import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/button/primary_button.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/views/exam/widgets/exam/options.dart';

class FlashCardResult extends StatelessWidget {
  const FlashCardResult({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    return Scaffold(
      body: Column(
        children: [
          const CustomTop(title: ''),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: width * 0.05),
                    padding: EdgeInsets.symmetric(horizontal: width * 0.03,vertical: height * 0.02),
                    decoration: BoxDecoration(
                      color: const Color.fromRGBO(238, 245, 255, 1),
                      borderRadius: BorderRadius.circular(scaleFactor * 5),
                      boxShadow: const [
                        BoxShadow(
                          color: Color.fromRGBO(57, 113, 193, 0.25),
                          blurRadius: 3,
                          spreadRadius: 0,
                        ),
                      ]
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(text: 'SSC-Biology', color: AppColor.primaryColor, fontSize: 18, fontWeight: FontWeight.w600),
                        SizedBox(height: height * 0.01),
                        CustomText(text: 'Chapter One- Introduction', color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w600),
                        SizedBox(height: height * 0.01),
                        CustomText(text: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nam dignissim ante sit amet nisi porta mollis. ', color: AppColor.boxText, fontSize: 13, fontWeight: FontWeight.w400),
                        SizedBox(height: height * 0.02),
                        Center(child: CustomText(text: 'Time: 00:10', color: AppColor.primaryColor, fontSize: 16, fontWeight: FontWeight.w600)),
                        SizedBox(height: height * 0.02),
                        CustomText(text: 'Who is the father of Zoology?', color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w600),
                        SizedBox(height: height * 0.02),
                        const Options(text: 'Sacratis', isSelected: false),
                        const Options(text: 'Aristotle', isSelected: true),
                        const Options(text: 'Pluto', isSelected: false),
                        const Options(text: 'alexender', isSelected: false),
                      ],
                    ),
                  ),
                ],
              ),
            )
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: width * 0.05,vertical: height * 0.05),
        child: PrimaryButton(
          onPressed: (){
            GoRouter.of(context).pushNamed(RouteConstants.flashCardSuccessful);
          }, 
          title: 'Submit',
        ),
      ),
    );
  }
}