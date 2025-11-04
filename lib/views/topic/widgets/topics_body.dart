import 'package:flutter/material.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/model/topics/topics_model.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/view_models/topics/topics_view_model.dart';
import 'package:medijoddha/views/topic/widgets/topics_card.dart';
import 'package:medijoddha/views/topic/widgets/topics_loading.dart';
import 'package:provider/provider.dart';

class TopicsBody extends StatelessWidget {
  const TopicsBody({super.key});

  @override
  Widget build(BuildContext context) {
    double width = Screen.screenWidth(context);
    return Expanded(
      child: Consumer<TopicsViewModel>(
        builder: (context, topicsViewModel, child) {
          return topicsViewModel.uiStatus == UiStatus.success && topicsViewModel.topics.isNotEmpty && topicsViewModel.topics.first.topics!.isNotEmpty ?
          ListView.builder(
            shrinkWrap: true,
            itemCount: topicsViewModel.topics.first.topics!.length,
            padding: EdgeInsets.zero,
            controller: topicsViewModel.scrollController,
            itemBuilder: (context, index) {
              return 
              topicsViewModel.topics.first.topics![index].chapterId == topicsViewModel.chapterId ?
              TopicsCard(
                index: index,
                topics: Topics(
                  chapterId: topicsViewModel.topics.first.topics![index].chapterId,
                  id: topicsViewModel.topics.first.topics![index].id,
                  image: topicsViewModel.topics.first.topics![index].image.toString(),
                  isDraft: topicsViewModel.topics.first.topics![index].isDraft,
                  isPublished: topicsViewModel.topics.first.topics![index].isPublished,
                  name: topicsViewModel.topics.first.topics![index].name,
                  shortDes: topicsViewModel.topics.first.topics![index].shortDes,
                  title: topicsViewModel.topics.first.topics![index].title,
                  updatedAt: topicsViewModel.topics.first.topics![index].updatedAt,
                  createdAt: topicsViewModel.topics.first.topics![index].createdAt,
                ),
              ) : const SizedBox();
            },
          ) : topicsViewModel.uiStatus == UiStatus.loading ?
          const TopicsLoading() :
          Center(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.05),
              child: const CustomText(text: 'No Topics Found In This Course', color: Colors.red, fontSize: 16, fontWeight: FontWeight.w600),
            ),
          );
        },
      ),
    );
  }
}