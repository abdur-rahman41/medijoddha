import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/view_models/banner/banner_view_model.dart';
import 'package:medijoddha/views/home/widgets/banner/banner_laoding.dart';
import 'package:provider/provider.dart';

class HomepageBanner extends StatefulWidget {
  const HomepageBanner({super.key});

  @override
  State<HomepageBanner> createState() => _HomepageBannerState();
}

class _HomepageBannerState extends State<HomepageBanner> {

  int currentIndex = 0;

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_){
      final bannerViewModel = Provider.of<BannerViewModel>(context,listen: false);
      if(bannerViewModel.uiStatus != UiStatus.success){
        bannerViewModel.fetchBanners();
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: width * 0.05),
      child: Consumer<BannerViewModel>(
        builder: (context, bannerViewModel, child) {
          return bannerViewModel.uiStatus == UiStatus.success && bannerViewModel.banners.isNotEmpty && bannerViewModel.banners.first.banners!.isNotEmpty ?
          Column(
            children: [
              CarouselSlider(
                items: bannerViewModel.banners.first.banners!.map((item) {
                  return ClipRRect(
                    borderRadius: BorderRadiusGeometry.circular(scaleFactor * 7),
                    child: Image.network(item.image.toString(),width: width),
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
              SizedBox(height: height * 0.02),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DotsIndicator(
                  dotsCount: bannerViewModel.banners.first.banners!.length,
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
          ): 
          const BannerLaoding();
        },
      ),
    );
  }
}