import 'package:flutter/material.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/widgets/custom_shimmer.dart';

class RepliesLoading extends StatelessWidget {
  const RepliesLoading({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    return ListView.builder(
      shrinkWrap: true,
      itemCount: 10,
      padding: EdgeInsets.symmetric(horizontal: width * 0.05),
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: width * 0.1,
              width: width * 0.1,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.grey.shade200,
              ),
            ),
            SizedBox(width: width * 0.05),
            Expanded(
              child: CustomShimmer(
                child: Container(
                  width: width,
                  margin: EdgeInsets.only(bottom: height * 0.02),
                  padding: EdgeInsets.symmetric(horizontal: width * 0.03,vertical: height * 0.02),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(scaleFactor * 7),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.shade200,
                        blurRadius: 2,
                        spreadRadius: 2,
                      ),
                    ]
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(height: height * 0.015,width: width * 0.5,color: Colors.grey.shade200),
                      SizedBox(height: height * 0.007),
                      Container(height: height * 0.01,width: width * 0.3,color: Colors.grey.shade200),
                      SizedBox(height: height * 0.01),
                      Container(height: height * 0.05,width: width * 0.8,color: Colors.grey.shade200),
                    ],
                  ),
                ),
              ),
            )
          ],
        );
      },
    );
  }
}