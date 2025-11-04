import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/view_models/medical_admission/medical_notice_view_model.dart';
import 'package:provider/provider.dart';

class AdmissionNoticeCard extends StatelessWidget {
  final int index;
  final String title;
  final String description;
  final String image;
  final String date;
  const AdmissionNoticeCard({super.key, required this.index, required this.title, required this.description, required this.image, required this.date});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    final medicalNoticeViewModel = Provider.of<MedicalNoticeViewModel>(context,listen: false);
    return GestureDetector(
      onTap: (){
        medicalNoticeViewModel.noticeIndex = index;
        GoRouter.of(context).pushNamed(RouteConstants.medicalAdmissionNoticeDetails);
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: width * 0.03,vertical: height * 0.02),
        margin: EdgeInsets.symmetric(horizontal: width * 0.05,vertical: height * 0.01),
        decoration: BoxDecoration(
          color: const Color.fromRGBO(238, 245, 255, 1),
          borderRadius: BorderRadius.circular(scaleFactor * 5)
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: CustomText(text: title, color: AppColor.primaryColor, fontSize: 14, fontWeight: FontWeight.w600),
                ),
                SizedBox(width: width * 0.03),
                CustomText(text: date, color: AppColor.textColor, fontSize: 12, fontWeight: FontWeight.w400),
              ],
            ),
            SizedBox(height: height * 0.01),
            Row(
              children: [
                Expanded(
                  child: CustomText(text: description, color: AppColor.boxText, fontSize: 13, fontWeight: FontWeight.w400,maxLine: 1,textOverflow: TextOverflow.ellipsis),
                ),
                SizedBox(width: width * 0.03),
                Icon(Icons.keyboard_arrow_right_sharp,color: AppColor.primaryColor,size: scaleFactor * 30),
              ],
            ),
            SizedBox(height: height * 0.01),
            image.isNotEmpty ?
            ClipRRect(
              borderRadius: BorderRadius.circular(scaleFactor * 7),
              child: Image.network(image,width: width),
            ) : const SizedBox(),
            SizedBox(height: height * 0.01),
          ],
        ),
      ),
    );
  }
}