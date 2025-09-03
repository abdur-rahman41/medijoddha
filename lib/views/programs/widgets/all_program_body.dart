import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/views/programs/widgets/program_card.dart';

class AllProgramBody extends StatelessWidget {
  const AllProgramBody({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsetsGeometry.symmetric(horizontal: width * 0.05),
            child: CustomText(text: 'All Programs', color: AppColor.textColor, fontSize: 16, fontWeight: FontWeight.w500),
          ),
          SizedBox(height: height * 0.02),
          Expanded(
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: 20,
              padding: EdgeInsets.zero,
              itemBuilder: (context, index) {
                return const ProgramCard(
                  courseType: 'SSC Cources',
                  courseName: 'Biology + Chemistry',
                  details: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Maecenas vitae justo porttitor, mattis augue ac, consectetur turpis.',
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}