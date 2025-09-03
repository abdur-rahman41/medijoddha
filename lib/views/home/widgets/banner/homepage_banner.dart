import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/images/app_images.dart';
import 'package:medijoddha/resources/responsive/screen.dart';

class HomepageBanner extends StatefulWidget {
  const HomepageBanner({super.key});

  @override
  State<HomepageBanner> createState() => _HomepageBannerState();
}

class _HomepageBannerState extends State<HomepageBanner> {

  int currentIndex = 0;
  
  List<String> banners = [
    AppImages.banner,
    AppImages.banner,
    AppImages.banner,
    AppImages.banner,
  ];

  @override
  Widget build(BuildContext context) {
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: width * 0.05),
      child: Column(
        children: [
          CarouselSlider(
            items: banners.map((item) {
              return ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(scaleFactor * 7),
                child: Image.asset(item,width: width),
              );
            }).toList(),
            options: CarouselOptions(
              aspectRatio: 16/9,
              viewportFraction: 1,
              initialPage: currentIndex,
              enableInfiniteScroll: true,
              reverse: false,
              autoPlay: true,
              autoPlayInterval: const Duration(seconds: 3),
              autoPlayAnimationDuration: const Duration(milliseconds: 800),
              autoPlayCurve: Curves.fastOutSlowIn,
              enlargeCenterPage: true,
              enlargeFactor: 0.3,
              onPageChanged: (index, reason) {
                setState(() {
                  currentIndex = index;
                });
              },
              scrollDirection: Axis.horizontal,
            )
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DotsIndicator(
              dotsCount: 4,
              position: double.parse(currentIndex.toString()),
              decorator: DotsDecorator(
                color: const Color.fromRGBO(190, 182, 182, 1),
                activeColor: AppColor.primaryColor,
                spacing: EdgeInsets.symmetric(horizontal: width * 0.01),
                size: Size(scaleFactor * 10, scaleFactor * 10),
                activeSize: Size(scaleFactor * 10, scaleFactor * 10),
              ),
            ),
          ),
        ],
      ),
    );
  }
}