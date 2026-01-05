import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/images/app_images.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';

class VideoCard extends StatelessWidget {
  final String title;
  final String subTitle;
  final String videoUrl;
  final String thumbnailUrl;
  const VideoCard({super.key, required this.title, required this.subTitle, required this.videoUrl, required this.thumbnailUrl});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    return GestureDetector(
      onTap: (){
        GoRouter.of(context).pushNamed(RouteConstants.videoPlayer, pathParameters: {'videoUrl' : videoUrl});
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: width * 0.03,vertical: height * 0.01),
        margin: EdgeInsets.symmetric(horizontal: width * 0.05,vertical: height * 0.01),
        decoration: BoxDecoration(
          color: AppColor.box,
          borderRadius: BorderRadius.circular(scaleFactor * 8),
          border: Border.all(color: AppColor.primaryColor),
        ),
        child: Row(
          children: [
            Container(
              height: width * 0.2,
              width: width * 0.3,
              padding: EdgeInsets.all(scaleFactor * 25),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(scaleFactor * 8),
                image: DecorationImage(
                  image: NetworkImage(thumbnailUrl),
                  fit: BoxFit.cover,
                ),
              ),
              child: Image.asset(AppImages.videoIcon,width: width * 0.2,color: Colors.white),
            ),
            SizedBox(width: width * 0.05),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(text: title, color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w500,maxLine: 1),
                  SizedBox(height: height * 0.01),
                  CustomText(text: subTitle, color: AppColor.boxText, fontSize: 12, fontWeight: FontWeight.w400,maxLine: 2,textOverflow: TextOverflow.ellipsis),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}