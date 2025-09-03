import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';

class QuestionDetailsBody extends StatelessWidget {
  const QuestionDetailsBody({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    return Expanded(
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: width * 0.05,vertical: height * 0.02),
        padding: EdgeInsets.symmetric(vertical: height * 0.02),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(scaleFactor * 5),
          boxShadow: const [
            BoxShadow(
              color: Color.fromRGBO(0, 0, 0, 0.15),
              blurRadius: 3,
              spreadRadius: 0,
            ),
          ]
        ),
        child: ListView.builder(
          shrinkWrap: true,
          itemCount: 10,
          padding: EdgeInsets.zero,
          itemBuilder: (context, index) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.03),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(text: 'Q1. Who is the father of Botany?', color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w600),
                      SizedBox(height: height * 0.01),
                      CustomText(text: 'Nullam sed condimentum tortor, quis feugiat purus. Nunc massa diam, malesuada vitae dapibus at, auctor malesuada mauris. Proin rhoncus, dui ac aliquam mattis, felis urna aliquam urna, quis blandit augue quam a magna. Pellentesque non venenatis metus. Suspendisse tristique efficitur pellentesque.', color: AppColor.textColor, fontSize: 12, fontWeight: FontWeight.w400),
                    ],
                  ),
                ),
                SizedBox(height: height * 0.01),
                Divider(color: AppColor.box,thickness: width * 0.005),
                SizedBox(height: height * 0.01),
              ],
            );
          },
        ),
      )
    );
  }
}