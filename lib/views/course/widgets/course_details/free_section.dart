import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/data/free_section_data.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/views/course/widgets/course_details/section_card.dart';

class FreeSection extends StatelessWidget {
  const FreeSection({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    return GestureDetector(
      onTap: (){
        GoRouter.of(context).pushNamed(RouteConstants.chapter);
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: width * 0.05,vertical: height * 0.01),
        padding: EdgeInsets.symmetric(horizontal: width * 0.05,vertical: height * 0.01),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(scaleFactor * 5),
          boxShadow: const[
            BoxShadow(
              color: Color.fromRGBO(0, 0, 0, 0.25),
              blurRadius: 5,
              spreadRadius: 0,
            )
          ]
        ),
        child: Column(
          children: [
            SizedBox(height: height * 0.02),
            Row(
              children: [
                CustomText(text: 'Free Section', color: AppColor.primaryColor, fontSize: 16, fontWeight: FontWeight.w600),
                SizedBox(width: width * 0.03),
                Icon(Icons.check_box,color: AppColor.primaryColor,size: scaleFactor * 25),
              ],
            ),
            SizedBox(height: height * 0.02),
            ListView.builder(
              shrinkWrap: true,
              itemCount: FreeSectionData.freeSection.length,
              padding: EdgeInsets.zero,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: (){
                    FreeSectionData.freeSectionNavigation(index);
                  },
                  child: SectionCard(
                    imageUrl: FreeSectionData.freeSection.values.elementAt(index), 
                    title: FreeSectionData.freeSection.keys.elementAt(index),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}