import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/images/app_images.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';

class MedicalAdmissionProcess extends StatelessWidget {
  const MedicalAdmissionProcess({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CustomTop(title: 'Admission Process'),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(scaleFactor * 5),
                      child: Image.asset(AppImages.students,width: width),
                    ),
                    SizedBox(height: height * 0.02),
                    CustomText(text: 'Description', color: AppColor.textColor, fontSize: 16, fontWeight: FontWeight.w600),
                    SizedBox(height: height * 0.02),
                    CustomText(text: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nam dignissim ante sit amet nisi porta mollis. \n\nSuspendisse mollis ligula vitae turpis gravida, in pretium ante dictum. \n\nNullam at diam fermentum, porta purus vitae, hendrerit libero.\n\nDonec neque justo, dapibus ut tristique ut, mollis vitae diam. Ut dignissim eros id gravida viverra. Morbi dictum tellus ac magna accumsan porttitor. Integer magna quam, posuere id eleifend eget, gravida in erat.\n\nNunc dapibus id risus vel vehicula. Vestibulum dictum dolor nec quam eleifend congue. Morbi pretium semper pharetra. \n\nUt commodo posuere massa, sit amet lacinia leo accumsan ac. Vestibulum augue nisi, tempor cursus orci ut, dignissim \n\nvulputate mauris. Vivamus eros lacus, laoreet quis scelerisque nec, maximus eu erat. Sed ac placerat lectus.\n\nCurabitur laoreet tortor non nisi faucibus semper. Nunc scelerisque, urna vitae varius faucibus, libero neque tincidunt nisl, ut volutpat eros arcu nec velit.\n\nQuisque bibendum imperdiet lacus, a aliquam felis eleifend in. Nunc pharetra ultricies neque, eget eleifend massa dictum id. Integer id lectus quis nisi egestas viverra.', color: AppColor.boxText, fontSize: 14, fontWeight: FontWeight.w400),
                    SizedBox(height: height * 0.02),
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}