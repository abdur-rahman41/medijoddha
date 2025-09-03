import 'package:flutter/material.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/views/profile/widgets/student/edit_profile/edit_profile_body.dart';
import 'package:medijoddha/views/profile/widgets/student/edit_profile/edit_profile_top.dart';

class EditProfile extends StatelessWidget {
  const EditProfile({super.key});

  @override
  Widget build(BuildContext context) {
    double width = Screen.screenWidth(context);
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: width * 0.05),
        child: const SingleChildScrollView(
          child: Column(
            children: [
              EditProfileTop(),
              EditProfileBody(),
            ],
          ),
        ),
      ),
    );
  }
}