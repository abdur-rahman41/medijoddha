import 'package:flutter/material.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/widgets/custom_shimmer.dart';

class FavouriteLoading extends StatelessWidget {
  const FavouriteLoading({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    return ListView.builder(
      shrinkWrap: true,
      itemCount: 20,
      padding: EdgeInsets.zero,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        return CustomShimmer(
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: width * 0.05,vertical: height * 0.01),
            padding: EdgeInsets.symmetric(horizontal: width * 0.03,vertical: height * 0.01),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(scaleFactor * 8),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade200,
                  spreadRadius: 3,
                  blurRadius: 3,
                )
              ]
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      height: height * 0.02,
                      width: width * 0.05,
                      color: Colors.grey.shade200,
                    ),
                    SizedBox(width: width * 0.05),
                    Container(
                      height: height * 0.02,
                      width: width * 0.3,
                      color: Colors.grey.shade200,
                    ),
                    const Expanded(
                      child: SizedBox(),
                    ),
                    Icon(Icons.favorite, size: scaleFactor * 30, color: Colors.grey.shade200),
                  ],
                ),
                SizedBox(height: height * 0.01),
                Container(
                  height: height * 0.04,
                  width: width * 0.6,
                  color: Colors.grey.shade200,
                ),
                SizedBox(height: height * 0.01),
                ListView.builder(
                  shrinkWrap: true,
                  itemCount: 4,
                  padding: EdgeInsets.zero,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: EdgeInsets.only(bottom: height * 0.01),
                      child: Row(
                        children: [
                          Icon(Icons.circle, size: scaleFactor * 25, color: Colors.grey.shade200),
                          SizedBox(width: width * 0.03),
                          Expanded(
                            child: Container(
                              height: height * 0.015,
                              width: width,
                              color: Colors.grey.shade200,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}