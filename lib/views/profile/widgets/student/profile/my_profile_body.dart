import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/button/primary_button.dart';
import 'package:medijoddha/reusable/text_field.dart/dummy_text_field.dart';
import 'package:medijoddha/view_models/profile/student_profile_view_model.dart';
import 'package:provider/provider.dart';

class MyProfileBody extends StatelessWidget {
  const MyProfileBody({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    return Consumer<StudentProfileViewModel>(
      builder: (context, studentProfileViewModel, child) {
        var student = studentProfileViewModel.profile.first.user;
        return Column(
          children: [
            DummyTextField(title: 'Full Name', value: student!.fullName.toString()),
            SizedBox(height: height * 0.02),
            DummyTextField(title: 'College/School/Admission', value: student.institutionName ?? ''),
            SizedBox(height: height * 0.02),
            DummyTextField(title: 'Class', value: student.className ?? ''),
            SizedBox(height: height * 0.02),
            DummyTextField(title: 'Mobile Number', value: student.mobileNumber.toString()),
            SizedBox(height: height * 0.02),
            DummyTextField(title: 'Email', value: student.email ?? ''),
            SizedBox(height: height * 0.05),
            PrimaryButton(
              onPressed: (){
                GoRouter.of(context).pushNamed(RouteConstants.editProfile);
              }, 
              title: 'Edit Profile',
            ),
            SizedBox(height: height * 0.02),
          ],
        );
      },
    );
  }
}