import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/data/more_data.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';

class MoreCard extends StatelessWidget {
  final int index;
  final String imageUrl;
  final String title;
  final bool isNetworkImage;
  const MoreCard({super.key, required this.index, required this.imageUrl, required this.title, required this.isNetworkImage});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    return GestureDetector(
      onTap: (){
        MoreData.morePageNavigation(context,index);
      },
      child: Container(
        width: width,
        margin: EdgeInsets.symmetric(horizontal: width * 0.05,vertical: height * 0.01),
        padding: EdgeInsets.symmetric(horizontal: width * 0.03,vertical: height * 0.015),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(scaleFactor * 5),
          boxShadow: const [
            BoxShadow(
            blurRadius: 2,
            spreadRadius: 0,
              color: Color.fromRGBO(106, 14, 56, 0.25),
            ),
          ]
        ),
        child: Row(
          children: [
            Image.asset(imageUrl,width: width * 0.07,color: (index==10) ? AppColor.primaryColor : null), 
            SizedBox(width: width * 0.05),
            Expanded(
              child: CustomText(text: title, color: AppColor.textColor, fontSize: 12, fontWeight: FontWeight.w400),
            ),
            SizedBox(width: width * 0.05),
            Icon(Icons.arrow_forward_ios,size: scaleFactor * 25,color: AppColor.primaryColor),
          ],
        ),
      ),
    );
  }
}