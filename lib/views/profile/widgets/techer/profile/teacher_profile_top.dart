import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/images/app_images.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';

class TeacherProfileTop extends StatelessWidget {
  const TeacherProfileTop({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(height: height * 0.1),
        Center(
          child: CircleAvatar(
            radius: scaleFactor * 40,
            backgroundColor: Colors.grey.shade200,
            backgroundImage: AssetImage(AppImages.userAvatar),
          ),
        ),
        SizedBox(height: height * 0.02),
        CustomText(text: 'Soykot Hosen', color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w600),
        SizedBox(height: height * 0.02),
      ],
    );
  }
}