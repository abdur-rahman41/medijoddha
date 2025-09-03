import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/views/exam/widgets/exam/options.dart';

class ExamCard extends StatelessWidget {
  const ExamCard({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    return Container(
      color: Colors.transparent,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(text: 'Who is the father of Zoology?', color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w600),
          SizedBox(height: height * 0.02),
          const Options(text: 'Sacratis', isSelected: false),
          const Options(text: 'Aristotle', isSelected: true),
          const Options(text: 'Pluto', isSelected: false),
          const Options(text: 'alexender', isSelected: false),
        ],
      ),
    );
  }
}