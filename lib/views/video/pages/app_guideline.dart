import 'package:flutter/material.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/views/video/widgets/video_card.dart';

class AppGuideline extends StatelessWidget {
  const AppGuideline({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const CustomTop(title: 'App Guideline'),
          Expanded(
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: 20,
              padding: EdgeInsets.zero,
              itemBuilder: (context, index) {
                return VideoCard(
                  title: 'Video ${index+1}',
                  subTitle: 'Suspendisse suscipit leo risus, sed facilisis magna accumsan sit amet. Maecena',
                  videoUrl: '',
                  thumbnailUrl: 'https://img.freepik.com/premium-psd/school-education-admission-youtube-thumbnail-web-banner-template_475351-410.jpg',
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}