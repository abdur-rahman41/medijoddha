import 'package:flutter/material.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/view_models/chapter/chapter_view_model.dart';
import 'package:medijoddha/views/chapter/widgets/chapter/chapter_card.dart';
import 'package:medijoddha/views/chapter/widgets/chapter/chapter_loading.dart';
import 'package:provider/provider.dart';

class ChapterBody extends StatefulWidget {
  const ChapterBody({super.key});

  @override
  State<ChapterBody> createState() => _ChapterBodyState();
}

class _ChapterBodyState extends State<ChapterBody> {

  ChapterViewModel? chapterViewModel;

  @override
  void initState() {
    chapterViewModel = Provider.of<ChapterViewModel>(context,listen: false);
    WidgetsBinding.instance.addPostFrameCallback((_){
      chapterViewModel!.fetchchapters();
      chapterViewModel!.scrollController.addListener(chapterViewModel!.onMaxScroll);
    });
    super.initState();
  }

  @override
  void dispose() {
    chapterViewModel!.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    return Expanded(
      child: Consumer<ChapterViewModel>(
        builder: (context, chapterViewModel, child) {
          return chapterViewModel.uiStatus == UiStatus.success && chapterViewModel.chapters.isNotEmpty && chapterViewModel.chapters.first.chapters!.isNotEmpty ?
          Column(
            children: [
              Expanded(
                child: ListView.builder(
                  shrinkWrap: true,
                  controller: chapterViewModel.scrollController,
                  itemCount: chapterViewModel.chapters.first.chapters!.length,
                  padding: EdgeInsets.zero,
                  itemBuilder: (context, index) {
                    return ChapterCard(
                      chapterId: chapterViewModel.chapters.first.chapters![index].id!,
                      subjectId: chapterViewModel.chapters.first.chapters![index].subjectId!,
                      title: chapterViewModel.chapters.first.chapters![index].title.toString(),
                      description: chapterViewModel.chapters.first.chapters![index].shortDes.toString(),
                      navigateIndex: chapterViewModel.navigateIndex,
                    );
                  },
                ),
              ),
              chapterViewModel.moreStatus == UiStatus.loading ?
              Column(
                children: [
                  SizedBox(height: height * 0.005),
                  SizedBox(
                    height: width * 0.07,
                    width: width * 0.07,
                    child: CircularProgressIndicator(color: AppColor.primaryColor),
                  ),
                ],
              ) : const SizedBox(),
            ],
          ) : chapterViewModel.uiStatus == UiStatus.loading ?
          const ChapterLoading() :
          Center(
            child: Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: width * 0.05,vertical: height * 0.1),
              child: const CustomText(text: 'No Chapter Content Found Right Now', color: Colors.red, fontSize: 16, fontWeight: FontWeight.w600),
            ),
          );
        },
      ),
    );
  }
}