import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';

class MedicalColleges extends StatelessWidget {
  const MedicalColleges({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    return Scaffold(
      body: Column(
        children: [
          const CustomTop(title: 'Medical Colleges'),
          Expanded(
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: 20,
              padding: EdgeInsets.zero,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: (){
                    GoRouter.of(context).pushNamed(RouteConstants.medicalCollegeDetails);
                  },
                  child: Container(
                    margin: EdgeInsets.symmetric(horizontal: width * 0.05,vertical: height * 0.01),
                    padding: EdgeInsets.symmetric(horizontal: width * 0.03,vertical: height * 0.02),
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
                    child: Row(
                      children: [
                        Expanded(
                          child: CustomText(text: (index%2==0) ? 'Dhaka Medical College' : 'Sir Salimullah Medical College', color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w500),
                        ),
                        SizedBox(width: width * 0.05),
                        Icon(Icons.arrow_forward_ios_rounded,size: scaleFactor * 20,color: AppColor.textColor),
                      ],
                    ),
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