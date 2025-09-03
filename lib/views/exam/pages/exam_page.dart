import 'package:flutter/material.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/button/primary_button.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/views/exam/widgets/exam/exam_body.dart';
import 'package:medijoddha/views/exam/widgets/exam/exam_report.dart';

class ExamPage extends StatelessWidget {
  const ExamPage({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    return Scaffold(
      body: const Column(
        children: [
          CustomTop(title: 'Exam One - Set 01'),
          ExamBody(),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: width * 0.05,vertical: height * 0.02),
        child: PrimaryButton(
          onPressed: (){
            examReport(context);
          }, 
          title: 'Submit'
        ),
      ),
    );
  }
}