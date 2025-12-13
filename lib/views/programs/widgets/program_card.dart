import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/view_models/constant/id_view_model.dart';
import 'package:medijoddha/view_models/courses/course_view_model.dart';
import 'package:provider/provider.dart';

class ProgramCard extends StatelessWidget {
  final int programId;
  final String programType;
  final String programName;
  final String details;
  const ProgramCard({super.key, required this.programId, required this.programType, required this.programName, required this.details});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    final idViewModel = Provider.of<IdViewModel>(context, listen: false);
    final courseViewModel = Provider.of<CourseViewModel>(context,listen: false);
    return GestureDetector(
      onTap: (){
        idViewModel.programId = programId;
        courseViewModel.programId = programId;
        courseViewModel.programName = programName;
        GoRouter.of(context).pushNamed(RouteConstants.menu);
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: width * 0.05,vertical: height * 0.01),
        padding: EdgeInsets.symmetric(horizontal: width * 0.05,vertical: height * 0.02),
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: CustomText(text: programName, color: AppColor.primaryColor, fontSize: 16, fontWeight: FontWeight.w600)
                ),
                SizedBox(width: width * 0.03),
                Container(
                  alignment: Alignment.center,
                  padding: EdgeInsets.symmetric(vertical: height * 0.01,horizontal: width * 0.05),
                  decoration: BoxDecoration(
                    color: AppColor.primaryColor,
                    borderRadius: BorderRadius.circular(scaleFactor * 8),
                  ),
                  child: Text(
                    'View Details',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      fontSize: scaleFactor * 12,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
                
              ],
            ),
            SizedBox(height: height * 0.01),
            CustomText(text: programType, color: const Color.fromRGBO(205, 48, 48, 1), fontSize: 13, fontWeight: FontWeight.w600),
            SizedBox(height: height * 0.01),
            CustomText(text: details, color: AppColor.textColor, fontSize: 13, fontWeight: FontWeight.w400,maxLine: 3,textOverflow: TextOverflow.ellipsis),
          ],
        ),
      ),
    );
  }
}