import 'package:flutter/material.dart';
import 'package:image_collage/image_collage.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/images/app_images.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';

class MedicalCollegeDetailsBody extends StatelessWidget {
  const MedicalCollegeDetailsBody({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: width * 0.05),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(scaleFactor * 5),
            child: Image.asset(AppImages.medicalCoverPhoto,width: width),
          ),
          SizedBox(height: height * 0.02),
          CustomText(text: 'Dhaka Medical College', color: AppColor.primaryColor, fontSize: 16, fontWeight: FontWeight.w600),
          SizedBox(height: height * 0.01),
          CustomText(text: 'Dhaka Medical College is a medical college and hospital located in Dhaka, the capital city of Bangladesh. It is situated in the Bakshibazar area of the city, close to the University of Dhaka and the Bangladesh University of Engineering and Technology.\n\nAfter beginning the journey in 10th July 1946, Dhaka Medical College established a new era in the history of medical education in Bangladesh. The original idea for the establishment of a medical college in Dhaka was placed to the British Government in 1939 but shelved because of World War II. After the war, a committee was formed in 1945 and on recommendation of the committee; Dhaka Medical College started its glorious journey on July 10, 1946.', color: AppColor.boxText, fontSize: 14, fontWeight: FontWeight.w400),
          SizedBox(height: height * 0.02),
          ImageCollage(
            images: [
              Img(image: AppImages.medicalOne,source: ImageSource.assets),
              Img(image: AppImages.medicalTwo,source: ImageSource.assets),
              Img(image: AppImages.medicalThree,source: ImageSource.assets),
              Img(image: AppImages.medicalThree,source: ImageSource.assets),
            ],
            onClick: (clickedImg, images){
            }
          ),
          SizedBox(height: height * 0.02),
          CustomText(text: 'Photos Of DMC', color: AppColor.primaryColor, fontSize: 16, fontWeight: FontWeight.w600),
          SizedBox(height: height * 0.01),
          CustomText(text: 'Dhaka Medical College is a medical college and hospital located in Dhaka, the capital city of Bangladesh. It is situated in the Bakshibazar area of the city, close to the University of Dhaka and the Bangladesh University of Engineering and Technology.\n\nAfter beginning the journey in 10th July 1946, Dhaka Medical College established a new era in the history of medical education in Bangladesh. The original idea for the establishment of a medical college in Dhaka was placed to the British Government in 1939 but shelved because of World War II. After the war, a committee was formed in 1945 and on recommendation of the committee; Dhaka Medical College started its glorious journey on July 10, 1946.', color: AppColor.boxText, fontSize: 14, fontWeight: FontWeight.w400),
          SizedBox(height: height * 0.02),
        ],
      ),
    );
  }
}