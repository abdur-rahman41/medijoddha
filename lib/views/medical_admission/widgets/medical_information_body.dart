import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/data/medical_admission_data.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';

class MedicalInformationBody extends StatelessWidget {
  const MedicalInformationBody({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    return Container(
      width: width,
      margin: EdgeInsets.symmetric(horizontal: width * 0.05),
      padding: EdgeInsetsDirectional.symmetric(horizontal: width * 0.03,vertical: height * 0.02),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(scaleFactor * 5),
        boxShadow: [
          BoxShadow(
            color: AppColor.shadowColor,
            blurRadius: 5,
            spreadRadius: 0,
          )
        ]
      ),
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: MedicalAdmissionData.medicalAddmissioninfo.length,   
        padding: EdgeInsets.zero,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: (){
              MedicalAdmissionData.medicalAddmissionNavigation(context, index);
            },
            child: Container(
              margin: EdgeInsets.only(bottom: height * 0.01),
              padding: EdgeInsetsDirectional.symmetric(horizontal: width * 0.03,vertical: height * 0.015),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(scaleFactor * 5),
                boxShadow: [
                  BoxShadow(
                    color: AppColor.shadowColor,
                    blurRadius: 5,
                    spreadRadius: 0,
                  )
                ],
              ),
              child: Row(
                children: [
                  Image.asset(MedicalAdmissionData.medicalAddmissioninfo.keys.elementAt(index),width: width * 0.07),
                  SizedBox(width: width * 0.03),
                  Expanded(
                    child: CustomText(text: MedicalAdmissionData.medicalAddmissioninfo.values.elementAt(index), color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w500),
                  ),
                  SizedBox(width: width * 0.03),
                  Icon(Icons.keyboard_arrow_right_outlined,size: scaleFactor * 20,color: AppColor.textColor),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}