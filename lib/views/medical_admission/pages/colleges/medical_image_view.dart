import 'package:flutter/material.dart';
import 'package:medijoddha/resources/images/app_images.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';

class MedicalImageView extends StatelessWidget {
  const MedicalImageView({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    return Scaffold(
      body: Column(
        children: [
          const CustomTop(title: 'Medical College Images'),
          Expanded(
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: 5,
              padding: EdgeInsets.zero,
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: height * 0.005,horizontal: width * 0.05),
                  child: ClipRRect(
                    borderRadius: BorderRadiusGeometry.circular(scaleFactor * 12),
                    child: Image.asset((index%2==0) ? AppImages.medicalTwo : AppImages.medicalThree, width: width),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}