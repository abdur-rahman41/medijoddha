import 'package:flutter/material.dart';

class Screen{

  static double designHeight = 867;
  static double designWidth = 411;

  static double screenHeight(BuildContext context){
    return MediaQuery.of(context).size.height;
  }

  static double screenWidth(BuildContext context){
    return MediaQuery.of(context).size.width;
  }
}