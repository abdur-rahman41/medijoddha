import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/images/app_images.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/button/primary_button.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/views/search_topic/widgets/search_topic_bar.dart';

class SearchAnyTopic extends StatelessWidget {
  const SearchAnyTopic({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    return Scaffold(
      body: Column(
        children: [
          const CustomTop(title: 'Search Any Topic'),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                child: Column(
                  children: [
                    SizedBox(height: height * 0.02),
                    const SearchTopicBar(),
                    SizedBox(height: height * 0.1),
                    CustomText(text: 'Search any topic by their name & get\nverified accurate answer', color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w600,textAlign: TextAlign.center),
                    SizedBox(height: height * 0.02),
                    Image.asset(AppImages.search,width: width * 0.4),
                    SizedBox(height: height * 0.02),
                  ],
                ),
              ),
            )
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: width * 0.05,vertical: height * 0.02),
        child: PrimaryButton(
          onPressed: (){
            GoRouter.of(context).pushNamed(RouteConstants.searchTopicResult);
          }, 
          title: 'Search',
        ),
      ),
    );
  }
}