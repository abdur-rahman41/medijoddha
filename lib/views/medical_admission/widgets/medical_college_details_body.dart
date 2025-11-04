import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:image_collage/image_collage.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/images/app_images.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/view_models/medical_admission/medical_college_view_model.dart';
import 'package:provider/provider.dart';

class MedicalCollegeDetailsBody extends StatelessWidget {
  const MedicalCollegeDetailsBody({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    final medicalCollegeViewModel = Provider.of<MedicalCollegeViewModel>(context,listen: false);
    var medicalCollegeDetails = medicalCollegeViewModel.medicalColleges.first.colleges![medicalCollegeViewModel.collegeIndex!];
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: width * 0.05),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(scaleFactor * 5),
            child: Image.network(medicalCollegeDetails.bannerImage.toString(),width: width),
          ),
          SizedBox(height: height * 0.02),
          Wrap(
            children: [
              CustomText(text: medicalCollegeDetails.name.toString(), color: AppColor.primaryColor, fontSize: 16, fontWeight: FontWeight.w600),
              CustomText(text: medicalCollegeDetails.shortName.toString(), color: AppColor.primaryColor, fontSize: 16, fontWeight: FontWeight.w600),
            ],
          ),
          CustomText(text: 'Established in ${medicalCollegeDetails.establishedYear.toString()}', color: AppColor.textColor, fontSize: 12, fontWeight: FontWeight.w400),
          SizedBox(height: height * 0.02),
          CustomText(text: medicalCollegeDetails.description.toString(), color: AppColor.boxText, fontSize: 14, fontWeight: FontWeight.w400),
          SizedBox(height: height * 0.02),
          CustomText(text: 'Photos Of DMC', color: AppColor.primaryColor, fontSize: 16, fontWeight: FontWeight.w600),
          SizedBox(height: height * 0.01),
          ImageCollage(
            images: [
              Img(image: AppImages.medicalOne,source: ImageSource.assets),
              Img(image: AppImages.medicalTwo,source: ImageSource.assets),
              Img(image: AppImages.medicalThree,source: ImageSource.assets),
              Img(image: AppImages.medicalThree,source: ImageSource.assets),
            ],
            onClick: (clickedImg, images){
              GoRouter.of(context).pushNamed(RouteConstants.medicalImageView);
            }
          ),   
          SizedBox(height: height * 0.02),
        ],
      ),
    );
  }
}