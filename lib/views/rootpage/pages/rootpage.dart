import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/views/home/page/homepage.dart';
import 'package:medijoddha/views/more/pages/more.dart';
import 'package:medijoddha/views/profile/pages/student/my_profile.dart';
import 'package:medijoddha/views/profile/pages/teacher/teacher_profile.dart';

class Rootpage extends StatefulWidget {
  const Rootpage({super.key});

  @override
  State<Rootpage> createState() => _RootpageState();
}

class _RootpageState extends State<Rootpage> {

  int currentIndex = 0;

  Map<IconData,String> bottomNavBar = {
    Icons.home : 'Home',
    Icons.manage_accounts : 'Teacher',
    Icons.person : 'Profile',
    Icons.apps_outlined : 'More',
  };

  List<Widget> pages = const [
    Homepage(),
    TeacherProfile(),
    MyProfile(),
    More(),
  ];

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    return Scaffold(
      body: pages[currentIndex],
      bottomNavigationBar: Container(
        padding: EdgeInsetsGeometry.symmetric(vertical: height * 0.01),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(
                bottomNavBar.length, 
                (index) {
                  return Expanded(
                    child: GestureDetector(
                      onTap: (){
                        setState(() {
                          currentIndex = index;
                        });
                      },
                      child: Container(
                        color: Colors.transparent,
                        child: Column(
                          children: [
                            Icon(bottomNavBar.keys.elementAt(index),size: scaleFactor * 25,color: (currentIndex == index) ? AppColor.primaryColor : AppColor.boxText),
                            SizedBox(height: height * 0.005),
                            CustomText(text: bottomNavBar.values.elementAt(index), color: (currentIndex == index) ? AppColor.primaryColor : AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w500),
                          ],
                        ),
                      ),
                    )
                  );
                },
              ) 
            ),
          ],
        ),
      ),
    );
  }
}