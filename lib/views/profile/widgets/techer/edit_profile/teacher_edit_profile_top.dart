import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/images/app_images.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';

class TeacherEditProfileTop extends StatelessWidget {
  const TeacherEditProfileTop({super.key});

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
            child: Align(
              alignment: Alignment.bottomRight,
              child: Container(
                padding: EdgeInsets.all(scaleFactor * 3),
                decoration: BoxDecoration(
                  color: AppColor.primaryColor,
                  shape: BoxShape.circle,
                ),
                child: Container(
                  padding: EdgeInsets.all(scaleFactor * 3),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.camera_alt_outlined,color: AppColor.primaryColor,size: scaleFactor * 15),
                ),
              ),
            ),
          ),
        ),
        SizedBox(height: height * 0.02),
        CustomText(text: 'Soykot Hosen', color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w600),
        SizedBox(height: height * 0.02),
      ],
    );
  }
}