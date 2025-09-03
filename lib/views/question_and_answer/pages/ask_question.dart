import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/button/primary_button.dart';
import 'package:medijoddha/reusable/text_field.dart/shadow_multiline_text_field.dart';
import 'package:medijoddha/reusable/text_field.dart/shadow_text_field.dart';
import 'package:medijoddha/reusable/widgets/custom_image_picker.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';

class AskQuestion extends StatelessWidget {
  const AskQuestion({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    return Scaffold(
      body: Column(
        children: [
          const CustomTop(title: 'Ask Any Question'),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.05),
            child: Column(
              children: [
                ShadowTextField(controller: TextEditingController(), hintText: 'Name', title: 'Name'),
                SizedBox(height: height * 0.02),
                ShadowMultilineTextField(controller: TextEditingController(), hintText: 'Your Question', title: 'Your Question'),
                SizedBox(height: height * 0.02),
                const CustomImagePicker(title: 'Image'),
                SizedBox(height: height * 0.05),
                PrimaryButton(
                  onPressed: (){
                    GoRouter.of(context).pushNamed(RouteConstants.doubtClear);
                  }, 
                  title: 'Submit',
                ),
                SizedBox(height: height * 0.02),
              ],
            ),
          ),
        ],
      ),
    );
  }
}