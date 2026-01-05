import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';

class SocialMediaCard extends StatelessWidget {
  final String imageUrl;
  final String title;
  const SocialMediaCard({super.key, required this.imageUrl, required this.title});

  @override
  Widget build(BuildContext context) {
   double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    return GestureDetector(
      onTap: (){
        
      },
      child: Container(
        width: width,
        margin: EdgeInsets.symmetric(horizontal: width * 0.05,vertical: height * 0.01),
        padding: EdgeInsets.symmetric(horizontal: width * 0.03,vertical: height * 0.01),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(scaleFactor * 7),
          border: Border.all(color: AppColor.primaryColor)
        ),
        child: Row(
          children: [
            imageUrl.isNotEmpty ? Image.network(imageUrl,width: width * 0.07) : const SizedBox(),
            SizedBox(width: width * 0.05),
            Expanded(
              child: CustomText(text: title, color: AppColor.textColor, fontSize: 12, fontWeight: FontWeight.w400),
            ),
            SizedBox(width: width * 0.05),
            Icon(Icons.arrow_forward_ios,size: scaleFactor * 20,color: AppColor.boxText),
          ],
        ),
      ),
    );
  }
}