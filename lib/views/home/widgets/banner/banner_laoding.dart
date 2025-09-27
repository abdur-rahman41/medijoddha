import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/widgets/custom_shimmer.dart';

class BannerLaoding extends StatelessWidget {
  const BannerLaoding({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    return Column(
      children: [
        CustomShimmer(
          child: Column(
            children: [
              Container(
                height: height * 0.15,
                width: width,
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(scaleFactor * 12),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: height * 0.02),
        DotsIndicator(
          dotsCount: 3,
          position: 1,
          decorator: DotsDecorator(
            color: const Color.fromRGBO(190, 182, 182, 1),
            activeColor: const Color.fromRGBO(190, 182, 182, 1),
            spacing: EdgeInsets.symmetric(horizontal: width * 0.01),
            size: Size(scaleFactor * 10, scaleFactor * 10),
            activeSize: Size(scaleFactor * 10, scaleFactor * 10),
          ),
        ),
      ],
    );
  }
}