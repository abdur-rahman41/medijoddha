import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/images/app_images.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/views/doubt_clear_question/widgets/details/replies_card.dart';

class Replies extends StatelessWidget {
  const Replies({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    return Column(
      children: [
        SizedBox(height: height * 0.02),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.05),
          child: Row(
            children: [
              CustomText(text: 'All Replies', color: AppColor.textColor, fontSize: 16, fontWeight: FontWeight.w600),
              SizedBox(width: width * 0.03),
              Icon(Icons.keyboard_arrow_down_rounded,size: scaleFactor * 20,color: AppColor.textColor),
            ],
          ),
        ),
        SizedBox(height: height * 0.02),
        ListView.builder(
          shrinkWrap: true,
          itemCount: 3,
          padding: EdgeInsets.zero,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            return RepliesCard(
              userAvatar: AppImages.userAvatar, 
              userName: 'Rashidatul Kobra',
              time: '10:00 PM', 
              comment: 'Nullam sed condimentum tortor, quis feugiat purus. Nunc massa diam, malesuada vitae dapibus at, auctor malesuada mauris. Proin rhoncus, dui ac aliquam mattis, felis urna aliquam urna, quis blandit augue',
            );
          },
        ),
      ],
    );
  }
}