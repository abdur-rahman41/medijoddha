import 'package:flutter/material.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/views/profile/widgets/student/profile/my_profile_body.dart';
import 'package:medijoddha/views/profile/widgets/student/profile/my_profile_top.dart';

class MyProfile extends StatelessWidget {
  const MyProfile({super.key});

  @override
  Widget build(BuildContext context) {
    double width = Screen.screenWidth(context);
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.05),
          child: const Column(
            children: [
              MyProfileTop(),
              MyProfileBody(),
            ],
          ),
        ),
      ),
    );
  }
}