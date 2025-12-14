import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/images/app_images.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/reusable/widgets/app_logo.dart';
import 'package:medijoddha/view_models/profile/student_profile_view_model.dart';
import 'package:provider/provider.dart';

class HomepageTop extends StatelessWidget {
  const HomepageTop({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    return Container(
      color: Colors.transparent,
      padding: EdgeInsets.only(left: width * 0.05,right: width * 0.05,top: height * 0.05,bottom: height * 0.03),
      child: Row(
        children: [
          const AppLogo(fontSize: 27),
          SizedBox(width: width * 0.05),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                GestureDetector(
                  onTap: () {
                    GoRouter.of(context).pushNamed(RouteConstants.favourite);
                  },
                  child: Icon(Icons.favorite, size: scaleFactor * 30, color: AppColor.primaryColor),
                ),
                SizedBox(width: width * 0.03),
                GestureDetector(
                  onTap: (){
                    //GoRouter.of(context).pushNamed(RouteConstants.notificationPage);
                  },
                  child: Material(
                    color: Colors.transparent,
                    child: Stack(
                      children: [
                        Icon(
                          Icons.notifications,
                          size: scaleFactor * 35,
                          color: AppColor.primaryColor,
                        ),
                        Positioned(
                          right: 0,
                          child: Container(
                            padding: EdgeInsets.all(scaleFactor * 2),
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle
                            ),
                            child: Container(
                              padding: EdgeInsets.all(scaleFactor * 5),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColor.primaryColor,
                              ),
                              child: const CustomText(text: '1', color: Colors.white, fontSize: 12, fontWeight: FontWeight.w400,textAlign: TextAlign.center),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: width * 0.05),
                Consumer<StudentProfileViewModel>(
                  builder: (context, studentProfileViewModel, child) {
                    return CircleAvatar(
                      radius: scaleFactor * 20,
                      backgroundColor: Colors.grey.shade100,
                      backgroundImage: studentProfileViewModel.profile.first.user!.image == null || studentProfileViewModel.profile.first.user!.image.toString().isNotEmpty ?
                      AssetImage(AppImages.userAvatar) : NetworkImage(studentProfileViewModel.profile.first.user!.image.toString()),
                    );
                  },
                ),
              ],
            )
          ),
        ],
      ),
    );
  }
}