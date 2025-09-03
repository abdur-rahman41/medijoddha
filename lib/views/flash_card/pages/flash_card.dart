import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/button/primary_button.dart';
import 'package:medijoddha/reusable/drop_down/shadow_drop_down.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';

class FlashCard extends StatelessWidget {
  const FlashCard({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    return Scaffold(
      body: Column(
        children: [
          const CustomTop(title: 'Flash Card'),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                child: Column(
                  children: [
                    SizedBox(height: height * 0.02),
                    ShadowDropDown(dropDownItem: const ['SSC','HSC'], hintText: 'Select Class', title: 'Select Class', initialValue: '', onChanged: (value) {}),
                    SizedBox(height: height * 0.02),
                    ShadowDropDown(dropDownItem: const ['Biology','Chemistry'], hintText: 'Select Subject', title: 'Select Subject', initialValue: '', onChanged: (value) {}),
                    SizedBox(height: height * 0.02),
                    ShadowDropDown(dropDownItem: const ['Chapter 1','Chapter 2'], hintText: 'Select Chapter', title: 'Select Chapter', initialValue: '', onChanged: (value) {}),
                    SizedBox(height: height * 0.02),
                    ShadowDropDown(dropDownItem: const ['Introduction','Cell'], hintText: 'Select Topic', title: 'Select Topic', initialValue: '', onChanged: (value) {}),
                    SizedBox(height: height * 0.1),
                  ],
                ),
              ),
            )
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: width * 0.05,vertical: height * 0.05),
        child: PrimaryButton(
          onPressed: (){
            GoRouter.of(context).pushNamed(RouteConstants.flashCardResult);
          }, 
          title: 'Next',
        ),
      ),
    );
  }
}