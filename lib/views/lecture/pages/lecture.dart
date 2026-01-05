import 'package:flutter/material.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/view_models/lecture/lecture_view_model.dart';
import 'package:medijoddha/views/video/widgets/video_card.dart';
import 'package:provider/provider.dart';

class Lecture extends StatelessWidget {
  const Lecture({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const CustomTop(title: 'Lecture And Notes'),
          Expanded(
            child: Consumer<LectureViewModel>(
              builder: (context, lectureViewModel, child) {
                return ListView.builder(
                  shrinkWrap: true,
                  itemCount: lectureViewModel.lectures.first.lectures!.length,
                  padding: EdgeInsets.zero,
                  itemBuilder: (context, index) {
                    return VideoCard(
                      title: lectureViewModel.lectures.first.lectures![index].course ?? '',
                      subTitle: lectureViewModel.lectures.first.lectures![index].notes ?? '',
                      videoUrl: lectureViewModel.lectures.first.lectures![index].url ?? '',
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