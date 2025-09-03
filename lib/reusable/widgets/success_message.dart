import 'package:elegant_notification/elegant_notification.dart';
import 'package:elegant_notification/resources/arrays.dart';
import 'package:elegant_notification/resources/stacked_options.dart';
import 'package:flutter/material.dart';
import 'package:medijoddha/core/routes/global_navigator.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';

void successMessage(String message){
  double width = Screen.screenWidth(globalNavigatorKey.currentContext!);
  double scaleFactor = width/Screen.designWidth;
  return ElegantNotification.success(
    width: width * 0.8,
    isDismissable: false,
    animationCurve: Curves.easeInOut,
    stackedOptions: StackedOptions(
      key: 'top',
      type: StackedType.same,
      itemOffset: const Offset(-5, -5),
    ),
    position: Alignment.topCenter,
    animation: AnimationType.fromTop,
    toastDuration: const Duration(seconds: 5),
    background: Colors.green,
    icon: Icon(Icons.check,color: Colors.white,size: scaleFactor * 25),
    title: const CustomText(text: 'Success', color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600),
    description: const CustomText(text: 'Message is Success', color: Colors.white, fontSize: 14, fontWeight: FontWeight.w400),
  ).show(globalNavigatorKey.currentContext!);
}