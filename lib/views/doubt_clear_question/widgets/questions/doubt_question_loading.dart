import 'package:flutter/material.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/widgets/custom_shimmer.dart';

class DoubtQuestionLoading extends StatelessWidget {
  const DoubtQuestionLoading({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    return ListView.builder(
      itemCount: 20,
      shrinkWrap: true,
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
                Container(width: width * 0.5,height: height * 0.02,color: Colors.grey.shade200),
                SizedBox(height: height * 0.01),
                Container(width: width,height: height * 0.02,color: Colors.grey.shade200),
                SizedBox(height: height * 0.02),
                ClipRRect(
                  borderRadius: BorderRadius.circular(scaleFactor * 7),
                  child: Container(width: width,height: height * 0.15,color: Colors.grey.shade200),
                ),
                SizedBox(height: height * 0.02),
                Align(
                  alignment: Alignment.centerRight,
                  child: Container(width: width * 0.2,height: height * 0.02,color: Colors.grey.shade200),
                )
              ],
            ),
          ),
        );
      },
    );
  }
}