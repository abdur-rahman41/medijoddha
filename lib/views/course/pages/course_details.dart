import 'package:flutter/material.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/views/course/widgets/course_details/free_section.dart';
import 'package:medijoddha/views/course/widgets/course_details/premium_section.dart';

class CourseDetails extends StatelessWidget {
  const CourseDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Column(
        children: [
          CustomTop(title: 'SSC Biology Course'),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  FreeSection(),
                  PremiumSection(),
                ],
              ),
            )
          ),
        ],
      ),
    );
  }
}