import 'dart:io';

import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/images/app_images.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/resources/service/image_picker_service.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';

class CustomImagePicker extends StatefulWidget {
  final String title;
  final ImagePickerService imagePickerService;
  const CustomImagePicker({super.key, required this.title, required this.imagePickerService});

  @override
  State<CustomImagePicker> createState() => _CustomImagePickerState();
}

class _CustomImagePickerState extends State<CustomImagePicker> {
  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(text: widget.title, color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w500),
        SizedBox(height: height * 0.01),
        GestureDetector(
          onTap: () async{
            await widget.imagePickerService.pickImageFromGallery();
            setState(() {});
          },
          child: Container(
            width: width,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(scaleFactor * 5),
              boxShadow: const [
                BoxShadow(
                  color: Color.fromRGBO(0, 0, 0, 0.25),
                  blurRadius: 3,
                  spreadRadius: 0,
                )
              ]
            ),
            child: widget.imagePickerService.pickedImage == null ?
            Padding(
              padding: EdgeInsets.symmetric(vertical: height * 0.05),
              child: Column(
                children: [
                  Image.asset(AppImages.upload,width: width * 0.1),
                  SizedBox(height: height * 0.01),
                  CustomText(text: 'Upload image here', color: AppColor.primaryColor, fontSize: 15, fontWeight: FontWeight.w500),
                ],
              ),
            ) : Padding(
              padding: EdgeInsets.all(scaleFactor * 5),
              child: Image.file(File(widget.imagePickerService.pickedImage!.path)),
            ),
          ),
        ),
      ],
    );
  }
}