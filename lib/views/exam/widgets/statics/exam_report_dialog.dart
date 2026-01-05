import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/reusable/text_field.dart/multiline_text_field.dart';
import 'package:medijoddha/reusable/widgets/custom_image_picker.dart';
import 'package:medijoddha/view_models/report/question_report_view_model.dart';
import 'package:provider/provider.dart';

examReportDialog(BuildContext context, int questionId){
  double height = Screen.screenHeight(context);
  double width = Screen.screenWidth(context);
  double scaleFactor = width/Screen.designWidth;
  final questionReportViewModel = Provider.of<QuestionReportViewModel>(context,listen: false);
  return showDialog(
    context: context, 
    builder: (context) {
      return Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(scaleFactor * 7),
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      height: height * 0.12,
                      width: width,
                      padding: EdgeInsets.only(top: height * 0.03),
                      decoration: BoxDecoration(
                        color: AppColor.primaryColor,
                        borderRadius: BorderRadius.only(topLeft: Radius.circular(scaleFactor * 7), topRight: Radius.circular(scaleFactor * 7)),
                      ),
                      child: const CustomText(text: 'MediJoddha', color: Colors.white, fontSize: 20, fontWeight: FontWeight.w600, textAlign: TextAlign.center),
                    ),
                    Positioned(
                      bottom: -(height * 0.03),
                      left: 0,
                      right: 0,
                      child: SizedBox(
                        width: width,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Container(
                              padding: EdgeInsets.all(scaleFactor * 7),
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(Icons.report, color: Colors.red, size: scaleFactor * 50),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                  child: Column(
                    children: [
                      SizedBox(height: height * 0.02),
                      MultilineCustomTextField(controller: questionReportViewModel.report, hintText: 'message', title: 'Message'),
                      SizedBox(height: height * 0.02),
                      CustomImagePicker(title: 'Image', imagePickerService: questionReportViewModel.imagePickerService),
                      SizedBox(height: height * 0.05),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                    questionReportViewModel.reportOnPressed(context, questionId);
                  },
                  child: Container(
                    width: width,
                    color: AppColor.primaryColor,
                    alignment: Alignment.center,
                    padding: EdgeInsets.symmetric(vertical: height * 0.02),
                    child: const CustomText(text: 'Submit', color: Colors.white, fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                )
              ],
            ),
          ),
        ),
      );
    },
  );
}