import 'package:flutter/material.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/view_models/app_guideline/app_guideline_view_model.dart';
import 'package:medijoddha/views/video/widgets/video_card.dart';
import 'package:provider/provider.dart';

class AppGuideline extends StatelessWidget {
  const AppGuideline({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const CustomTop(title: 'App Guideline'),
          Expanded(
            child: Consumer<AppGuidelineViewModel>(
              builder: (context, appGuidelineViewModel, child) {
                return ListView.builder(
                  shrinkWrap: true,
                  itemCount: appGuidelineViewModel.appGuideline.first.guidelines!.length,
                  padding: EdgeInsets.zero,
                  itemBuilder: (context, index) {
                    return VideoCard(
                      title: appGuidelineViewModel.appGuideline.first.guidelines![index].title ?? '',
                      subTitle: appGuidelineViewModel.appGuideline.first.guidelines![index].updatedAt!.split('T')[0],
                      videoUrl: appGuidelineViewModel.appGuideline.first.guidelines![index].video ?? '',
                      thumbnailUrl: 'https://img.freepik.com/premium-psd/school-education-admission-youtube-thumbnail-web-banner-template_475351-410.jpg',
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}