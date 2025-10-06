import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/view_models/chapter/all_chapter_view_model.dart';
import 'package:medijoddha/view_models/mnemonics/mnemonics_view_model.dart';
import 'package:medijoddha/view_models/subject/all_subject_view_model.dart';
import 'package:medijoddha/view_models/topics/all_topics_view_model.dart';
import 'package:provider/provider.dart';

class MnemonicsResultBody extends StatelessWidget {
  const MnemonicsResultBody({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    final mnemonicsViewModel = Provider.of<MnemonicsViewModel>(context,listen: false);
    final allChapterViewModel = Provider.of<AllChapterViewModel>(context,listen: false);
    final allSubjectViewModel = Provider.of<AllSubjectViewModel>(context,listen: false);
    final allTopicsViewModel = Provider.of<AllTopicsViewModel>(context,listen: false);
    return Expanded(
      child: ListView.builder(
        shrinkWrap: true,
        padding: EdgeInsets.zero,
        itemCount: mnemonicsViewModel.mnemonics.first.mnemonics!.length,
        itemBuilder: (context, index) {
          var mnemonics = mnemonicsViewModel.mnemonics.first.mnemonics![index];
          return Container(
            width: width,
            padding: EdgeInsets.symmetric(horizontal: width * 0.03),
            margin: EdgeInsets.symmetric(horizontal: width * 0.05,vertical: height * 0.02),
            decoration: BoxDecoration(
              color: const Color.fromRGBO(238, 245, 255, 1),
              borderRadius: BorderRadius.circular(scaleFactor * 5),
              boxShadow: const [
                BoxShadow(
                  color: Color.fromRGBO(57, 113, 193, 0.25),
                  blurRadius: 3,
                  spreadRadius: 0,
                )
              ]
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: height * 0.02),
                CustomText(text: allSubjectViewModel.subjectIdMap[mnemonics.subjectId] ?? 'Not Found', color: AppColor.primaryColor, fontSize: 18, fontWeight: FontWeight.w600),
                SizedBox(height: height * 0.01),
                CustomText(text: allChapterViewModel.chapterIdMap[mnemonics.chapterId] ?? 'Not Found', color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w600),
                SizedBox(height: height * 0.01),
                CustomText(text: allTopicsViewModel.topicIdMap[mnemonics.topicId] ?? 'No Found', color: AppColor.textColor, fontSize: 13, fontWeight: FontWeight.w400),
                SizedBox(height: height * 0.02),
                mnemonics.image != null ?
                Image.network(mnemonics.image,width: width) : const SizedBox(),
                SizedBox(height: height * 0.02),
                CustomText(text: 'Description', color: AppColor.textColor, fontSize: 16, fontWeight: FontWeight.w500),
                SizedBox(height: height * 0.01),
                CustomText(text: mnemonics.description.toString(), color: AppColor.boxText, fontSize: 14, fontWeight: FontWeight.w400),
                SizedBox(height: height * 0.02),
              ],
            ),
          );
        },
      ),
    );
  }
}