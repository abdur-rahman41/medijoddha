import 'package:flutter/material.dart';
import 'package:flutter_expanded_tile/flutter_expanded_tile.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/view_models/exam/exam_view_model.dart';
import 'package:provider/provider.dart';

class ExamFilter extends StatelessWidget {
  const ExamFilter({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    return Container(
      padding: EdgeInsets.symmetric(horizontal: width * 0.05),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: Colors.grey.shade300,width: width * 0.005),
          bottom: BorderSide(color: Colors.grey.shade300,width: width * 0.005),
        ),
      ),
      child: ExpandedTile(
        title: CustomText(text: 'Filter Questions', color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w600), 
        controller: ExpandedTileController(),
        contentseparator: 0,
        footerSeparator: 0,
        theme: ExpandedTileThemeData(
          contentBackgroundColor: Colors.white,
          contentSeparatorColor: Colors.white,
          titlePadding: EdgeInsets.zero,
          headerPadding: EdgeInsets.symmetric(vertical: height * 0.01),
          contentPadding: EdgeInsets.zero,
          footerPadding: EdgeInsets.zero,
          headerSplashColor: Colors.transparent,
        ),
        content: Container(
          width: width,
          color: Colors.white,
          child: Consumer<ExamViewModel>(
            builder: (context, examViewModel, child) {
              return Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: CustomText(text: 'Show Answer', color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w500),
                      ),
                      SizedBox(width: width * 0.05),
                      Switch(
                        value: examViewModel.showAnswer,
                        activeColor: AppColor.primaryColor,
                        onChanged: (value) {
                          examViewModel.changeShowAnswer(value);
                        },
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: CustomText(text: 'Show Description', color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w500),
                      ),
                      SizedBox(width: width * 0.05),
                      Switch(
                        value: examViewModel.showDescription,
                        activeColor: AppColor.primaryColor,
                        onChanged: (value) {
                          examViewModel.changeShowDescription(value);
                        },
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: CustomText(text: 'Show Options', color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w500),
                      ),
                      SizedBox(width: width * 0.05),
                      Switch(
                        value: examViewModel.showOptions,
                        activeColor: AppColor.primaryColor,
                        onChanged: (value) {
                          examViewModel.changeShowOptions(value);
                        },
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}