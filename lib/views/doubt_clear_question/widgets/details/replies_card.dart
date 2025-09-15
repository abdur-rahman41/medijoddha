import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';

class RepliesCard extends StatelessWidget {
  final String userAvatar;
  final String userName;
  final String time;
  final String comment;
  final String answerImage;
  const RepliesCard({super.key, required this.userAvatar, required this.userName, required this.time, required this.comment, required this.answerImage});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    return Padding(
      padding: EdgeInsets.only(bottom: height * 0.02),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: width * 0.05),
          CircleAvatar(
            radius: scaleFactor * 25,
            backgroundColor: Colors.grey.shade200,
            backgroundImage: AssetImage(userAvatar),
          ),
          SizedBox(width: width * 0.05),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: width,
                  padding: EdgeInsets.symmetric(horizontal: width * 0.03,vertical: height * 0.02),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(scaleFactor * 5),
                    boxShadow: const [
                      BoxShadow(
                        color: Color.fromRGBO(0, 0, 0, 0.25),
                        blurRadius: 3,
                        spreadRadius: 0,
                      )
                    ]
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(text: userName, color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w700),
                      SizedBox(height: height * 0.005),
                      CustomText(text: time, color: AppColor.textColor, fontSize: 10, fontWeight: FontWeight.w500),
                      SizedBox(height: height * 0.02),
                      CustomText(text: comment, color: AppColor.textColor, fontSize: 13, fontWeight: FontWeight.w500),
                      answerImage.isNotEmpty ? 
                      Column(
                        children: [
                          SizedBox(height: height * 0.02),
                          ClipRRect(
                            borderRadius: BorderRadiusGeometry.circular(scaleFactor * 5),
                            child: Image.network(answerImage,width: width),
                          ),
                        ],
                      ) : const SizedBox(),
                    ],
                  ),
                ),
                SizedBox(height: height * 0.01),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.03),
                  child: Row(
                    children: [
                      Flexible(
                        child: CustomText(text: '1 hr', color: AppColor.textColor, fontSize: 13, fontWeight: FontWeight.w500),
                      ),
                      SizedBox(width: width * 0.03),
                      Flexible(
                        child: CustomText(text: 'Reply', color: AppColor.textColor, fontSize: 13, fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
          SizedBox(width: width * 0.05),
        ],
      ),
    );
  }
}