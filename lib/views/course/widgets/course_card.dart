import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/view_models/constant/id_view_model.dart';
import 'package:medijoddha/view_models/subject/subject_view_model.dart';
import 'package:provider/provider.dart';

class CourseCard extends StatelessWidget {
  final int index;
  final int courseId;
  final String courseImage;
  final String courseName;
  final String details;
  const CourseCard({super.key, required this.index, required this.courseId, required this.courseImage, required this.courseName, required this.details});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    final idViewModel = Provider.of<IdViewModel>(context, listen: false);
    final subjectViewModel = Provider.of<SubjectViewModel>(context,listen: false);
    return GestureDetector(
      onTap: (){
        idViewModel.courseId = courseId;
        subjectViewModel.courseId = courseId;
        subjectViewModel.courseName = courseName;
        GoRouter.of(context).pushNamed(RouteConstants.subjects);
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
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(text: courseName, color: (index%2==0) ? const Color.fromRGBO(99, 138, 22, 1) : const Color.fromRGBO(3, 104, 140, 1), fontSize: 16, fontWeight: FontWeight.w600),
                  SizedBox(height: height * 0.005),
                  CustomText(text: details, color: AppColor.boxText, fontSize: 13, fontWeight: FontWeight.w400,maxLine: 3,textOverflow: TextOverflow.ellipsis),
                ],
              )
            ),
            SizedBox(width: width * 0.05),
            Container(
              width: width * 0.15,
              color: Colors.transparent,
              child: Image.network(courseImage,width: width * 0.15),
            ),
          ],
        )
      ),
    );
  }
}