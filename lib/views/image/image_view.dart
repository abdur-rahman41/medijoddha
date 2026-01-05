import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:photo_view/photo_view.dart';

class ImageView extends StatelessWidget {
  final String imageUrl;
  const ImageView({super.key, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    return Scaffold(
      body: Stack(
        children: [
          Center(
            child: PhotoView(
              imageProvider: NetworkImage(imageUrl),
            )
          ),
          Positioned(
            top: height * 0.05,
            left: width * 0.05,
            child: GestureDetector(
              onTap: (){
                GoRouter.of(context).pop();
              },
              child: Container(
                padding: EdgeInsets.all(scaleFactor * 7),
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.shade200,
                      blurRadius: 2,
                      spreadRadius: 0,
                    )
                  ]
                ),
                child: Icon(Icons.arrow_back_ios_new, size: scaleFactor * 20, color: AppColor.textColor),
              ),
            ),
          ),
        ],
      )
    );
  }
}