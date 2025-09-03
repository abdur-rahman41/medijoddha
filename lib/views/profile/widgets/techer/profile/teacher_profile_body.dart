import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/button/primary_button.dart';
import 'package:medijoddha/reusable/text_field.dart/dummy_text_field.dart';

class TeacherProfileBody extends StatelessWidget {
  const TeacherProfileBody({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    return Column(
      children: [
        const DummyTextField(title: 'Full Name', value: 'Soykot Hossen'),
        SizedBox(height: height * 0.02),
        const DummyTextField(title: 'College/School/Admission', value: 'School'),
        SizedBox(height: height * 0.02),
        const DummyTextField(title: 'School Name', value: 'School'),
        SizedBox(height: height * 0.02),
        const DummyTextField(title: 'Class', value: '9-10'),
        SizedBox(height: height * 0.02),
        const DummyTextField(title: 'Mobile Number', value: '01766577170'),
        SizedBox(height: height * 0.02),
        const DummyTextField(title: 'Email', value: 'email@gmail.com'),
        SizedBox(height: height * 0.05),
        PrimaryButton(
          onPressed: (){
            GoRouter.of(context).pushNamed(RouteConstants.teacherEditProfile);
          }, 
          title: 'Edit Profile',
        ),
        SizedBox(height: height * 0.02),
      ],
    );
  }
}