import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/images/app_images.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/view_models/profile/student_profile_view_model.dart';
import 'package:provider/provider.dart';

class MyProfileTop extends StatelessWidget {
  const MyProfileTop({super.key});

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
          child: Consumer<StudentProfileViewModel>(
            builder: (context, studentProfileViewModel, child) {
              return CircleAvatar(
                radius: scaleFactor * 40,
                backgroundColor: Colors.grey.shade100,
                backgroundImage: studentProfileViewModel.profile.first.user!.image == null || studentProfileViewModel.profile.first.user!.image.toString().isNotEmpty ?
                AssetImage(AppImages.userAvatar) : NetworkImage(studentProfileViewModel.profile.first.user!.image.toString()),
              );
            },
          ),
        ),
        SizedBox(height: height * 0.02),
        Consumer<StudentProfileViewModel>(
          builder: (context, studentProfileViewModel, child) {
            return CustomText(text: studentProfileViewModel.profile.first.user!.fullName.toString(), color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w600);
          },
        ),
        SizedBox(height: height * 0.001),
        Consumer<StudentProfileViewModel>(
          builder: (context, studentProfileViewModel, child) {
            return CustomText(text: 'Student ID: ${studentProfileViewModel.profile.first.user!.id.toString()}', color: AppColor.boxText, fontSize: 12, fontWeight: FontWeight.w500);
          },
        ),
        SizedBox(height: height * 0.02),
      ],
    );
  }
}