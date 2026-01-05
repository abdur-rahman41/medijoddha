import 'package:flutter/material.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/widgets/custom_shimmer.dart';

class ExamImageLoader extends StatelessWidget {
  final dynamic heightSize;
  const ExamImageLoader({super.key, this.heightSize});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    return CustomShimmer(
      child: Container(
        height: heightSize==null? height * 0.2 : height * heightSize,
        width: width,
        color: Colors.grey.shade200,
      ),
    );
  }
}