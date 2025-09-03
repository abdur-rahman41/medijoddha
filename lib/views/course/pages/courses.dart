import 'package:flutter/material.dart';
import 'package:medijoddha/resources/images/app_images.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/views/course/widgets/course/course_card.dart';

class Courses extends StatelessWidget {
  const Courses({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    return Scaffold(
      body: Column(
        children: [
          const CustomTop(title: 'SSC Programs'),
          Expanded(
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: 2,
              padding: EdgeInsets.only(top: height * 0.02),
              itemBuilder: (context, index) {
                return CourseCard(
                  index: index, 
                  courseImage: (index%2==0) ? AppImages.biology : AppImages.chemistry, 
                  courseName: (index%2==0) ? 'Biology Program' : 'Chemistry Program', 
                  details: 'Chapter wise MCQ, board questions, test papers, school wise test papers, model tests',
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}