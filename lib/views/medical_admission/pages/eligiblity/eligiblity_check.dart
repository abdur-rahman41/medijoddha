import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/button/primary_button.dart';
import 'package:medijoddha/reusable/drop_down/shadow_drop_down.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';

class EligiblityCheck extends StatelessWidget {
  const EligiblityCheck({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    return Scaffold(
      body: Column(
        children: [
          const CustomTop(title: 'Eligiblity Check'),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                child: Column(
                  children: [
                    SizedBox(height: height * 0.02),
                    ShadowDropDown(dropDownItem: const ['Science','Arts','Commerce'], hintText: 'Select Background', title: 'Select Background', initialValue: '', onChanged: (value){}),
                    SizedBox(height: height * 0.02),
                    ShadowDropDown(dropDownItem: const ['5.0','4.0','3.0'], hintText: 'SSC GPA', title: 'SSC GPA', initialValue: '', onChanged: (value){}),
                    SizedBox(height: height * 0.02),
                    ShadowDropDown(dropDownItem: const ['5.0','4.0','3.0'], hintText: 'HSC GPA', title: 'HSC GPA', initialValue: '', onChanged: (value){}),
                    SizedBox(height: height * 0.02),
                    ShadowDropDown(dropDownItem: const ['5.0','4.0','3.0'], hintText: 'HSC Biology', title: 'HSC Biology', initialValue: '', onChanged: (value){}),
                    SizedBox(height: height * 0.02),
                    ShadowDropDown(dropDownItem: const ['5.0','4.0','3.0'], hintText: 'HSC Chemistry', title: 'HSC Chemistry', initialValue: '', onChanged: (value){}),
                    SizedBox(height: height * 0.02),
                    ShadowDropDown(dropDownItem: const ['5.0','4.0','3.0'], hintText: 'HSC Math', title: 'HSC Math', initialValue: '', onChanged: (value){}),
                    SizedBox(height: height * 0.02),
                    ShadowDropDown(dropDownItem: const ['2022','2023','2024'], hintText: 'SSC Year', title: 'SSC Year', initialValue: '', onChanged: (value){}),
                    SizedBox(height: height * 0.02),
                    ShadowDropDown(dropDownItem: const ['2022','2023','2024'], hintText: 'HSC Year', title: 'HSC Year', initialValue: '', onChanged: (value){}),
                    SizedBox(height: height * 0.05),
                    PrimaryButton(
                      onPressed: (){
                        GoRouter.of(context).pushNamed(RouteConstants.eligiblityResult);
                      }, 
                      title: 'Check',
                    ),
                    SizedBox(height: height * 0.05),
                  ],
                ),
              ),
            )
          ),
        ],
      ),
    );
  }
}