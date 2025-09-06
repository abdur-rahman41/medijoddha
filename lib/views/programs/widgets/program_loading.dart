import 'package:flutter/material.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/widgets/custom_shimmer.dart';

class ProgramLoading extends StatelessWidget {
  const ProgramLoading({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width  = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    return ListView.builder(
      shrinkWrap: true,
      itemCount: 10,
      padding: EdgeInsets.zero,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        return CustomShimmer(
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: width * 0.05,vertical: height * 0.01),
            padding: EdgeInsets.symmetric(horizontal: width * 0.05,vertical: height * 0.02),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(scaleFactor * 5),
              boxShadow: const[
                BoxShadow(
                  color: Color.fromRGBO(0, 0, 0, 0.25),
                  blurRadius: 5,
                  spreadRadius: 0,
                )
              ]
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Container(height: height * 0.02, color: Colors.grey.shade200),
                    ),
                    SizedBox(width: width * 0.03),
                    Container(height: height * 0.02, width: width * 0.2, color: Colors.grey.shade200),
                  ],
                ),
                SizedBox(height: height * 0.01),
                Container(height: height * 0.02, width: width * 0.3, color: Colors.grey.shade200),
                SizedBox(height: height * 0.01),
                Container(height: height * 0.05, width: width, color: Colors.grey.shade200),
              ],
            ),
          ),
        );
      },
    );
  }
}