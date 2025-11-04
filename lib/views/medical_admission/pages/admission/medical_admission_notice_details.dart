import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/view_models/medical_admission/medical_notice_view_model.dart';
import 'package:provider/provider.dart';

class MedicalAdmissionNoticeDetails extends StatelessWidget {
  const MedicalAdmissionNoticeDetails({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width / Screen.designWidth;
    final medicalNoticeViewModel = Provider.of<MedicalNoticeViewModel>(context,listen: false);
    var notice = medicalNoticeViewModel.notices.first.notices![medicalNoticeViewModel.noticeIndex];
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CustomTop(title: "Notice Details"),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(text: notice.title ?? 'N/A', color: AppColor.primaryColor, fontSize: 16, fontWeight: FontWeight.w600),
                    SizedBox(height: height * 0.005),
                    CustomText(text: 'Year: ${notice.year.toString()}', color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w500),
                    SizedBox(height: height * 0.02),
                    CustomText(text: "Description", color: AppColor.textColor, fontSize: 16, fontWeight: FontWeight.w700),
                    SizedBox(height: height * 0.005),
                    CustomText(text: notice.description ?? 'N/A', color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w500),
                    SizedBox(height: height * 0.02),
                    notice.image != null ?
                    ClipRRect(
                      borderRadius: BorderRadiusGeometry.circular(scaleFactor * 12),
                      child: Image.network(notice.image,width: width),
                    ) : const SizedBox(),
                    SizedBox(height: height * 0.02),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}