import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';

mainLoading(BuildContext context){
  return showDialog(
    context: context, 
    builder: (context) {
      double width = Screen.screenWidth(context);
      double scaleFactor = width/Screen.designWidth;
      return PopScope(
        canPop: true,
        child: Dialog(
          backgroundColor: Colors.transparent,
          child: Center(
            child: LoadingAnimationWidget.hexagonDots(
              color: AppColor.primaryColor,
              size: scaleFactor * 50,
            ),
          ),
        ),
      );
    },
  );
}