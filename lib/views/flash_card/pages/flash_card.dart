import 'package:flutter/material.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/resources/images/app_images.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/button/primary_button.dart';
import 'package:medijoddha/reusable/drop_down/shadow_drop_down.dart';
import 'package:medijoddha/reusable/widgets/custom_card.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/view_models/chapter/all_chapter_view_model.dart';
import 'package:medijoddha/view_models/courses/course_view_model.dart';
import 'package:medijoddha/view_models/flashcard/flash_card_question_view_model.dart';
import 'package:medijoddha/view_models/subject/all_subject_view_model.dart';
import 'package:medijoddha/view_models/topics/all_topics_view_model.dart';
import 'package:provider/provider.dart';

class FlashCard extends StatefulWidget {
  const FlashCard({super.key});

  @override
  State<FlashCard> createState() => _FlashCardState();
}

class _FlashCardState extends State<FlashCard> {
   
  FlashCardQuestionViewModel? flashCardQuestionViewModel;
  CourseViewModel? courseViewModel;
  AllSubjectViewModel? allSubjectViewModel;
  AllChapterViewModel? allChapterViewModel;
  AllTopicsViewModel? allTopicsViewModel;

  @override
  void didChangeDependencies() {
    flashCardQuestionViewModel = Provider.of<FlashCardQuestionViewModel>(context,listen: false);
    courseViewModel = Provider.of<CourseViewModel>(context,listen: false);
    allChapterViewModel = Provider.of<AllChapterViewModel>(context,listen: false);
    allSubjectViewModel = Provider.of<AllSubjectViewModel>(context,listen: false);
    allTopicsViewModel = Provider.of<AllTopicsViewModel>(context,listen: false);
    super.didChangeDependencies();
  }

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_){
      courseViewModel!.fetchAllCourseByProgramId();
    });
    super.initState();
  }

  @override
  void dispose() {
    flashCardQuestionViewModel!.clear();
    courseViewModel!.clear();
    allSubjectViewModel!.clear();
    allChapterViewModel!.clear();
    allTopicsViewModel!.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    return Scaffold(
      body: Column(
        children: [
          const CustomTop(title: 'Flash Card'),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                child: Column(
                  children: [
                    SizedBox(height: height * 0.02),
                    Consumer<CourseViewModel>(
                      builder: (context, courseViewModel, child) {
                        return courseViewModel.uiStatus == UiStatus.success && courseViewModel.courseMap.isNotEmpty ?
                        ShadowDropDown(dropDownItem: courseViewModel.courseMap.keys.toList(), hintText: 'Select Course', title: 'Select Course', initialValue: '', onChanged: (value) {
                          flashCardQuestionViewModel!.courseId = courseViewModel.courseMap[value];
                          allSubjectViewModel!.courseId = flashCardQuestionViewModel!.courseId;
                          allSubjectViewModel!.fetchAllSubjects();
                        }):
                        courseViewModel.uiStatus == UiStatus.loading ?
                        const CustomCard(text: 'Loading...Please wait',title: 'Select Course',) : const CustomCard(text: 'No course available',title: 'Select Course',);
                      },
                    ),
                    SizedBox(height: height * 0.02),
                    Consumer<AllSubjectViewModel>(
                      builder: (context, allSubjectViewModel, child) {
                        return allSubjectViewModel.uiStatus == UiStatus.success && allSubjectViewModel.subjectMap.isNotEmpty ?
                        ShadowDropDown(dropDownItem: allSubjectViewModel.subjectMap.keys.toList(), hintText: 'Select Subject', title: 'Select Subject', initialValue: '', onChanged: (value) {
                          flashCardQuestionViewModel!.subjectId = allSubjectViewModel.subjectMap[value];
                          allChapterViewModel!.subjectId = flashCardQuestionViewModel!.subjectId;
                          allChapterViewModel!.fetchAllchapters();
                        }):
                        allSubjectViewModel.uiStatus == UiStatus.loading ?
                        const CustomCard(text: 'Loading...Please wait',title: 'Select Subject',) : 
                        (allSubjectViewModel.uiStatus == UiStatus.success && allSubjectViewModel.subjectMap.isEmpty) ?
                        const CustomCard(text: 'No Subject Found',title: 'Select Subject'):
                        const CustomCard(text: 'At First Select Course',title: 'Select Subject');
                      },
                    ),
                    SizedBox(height: height * 0.02),
                    Consumer<AllChapterViewModel>(
                      builder: (context, allChapterViewModel, child) {
                        return allChapterViewModel.uiStatus == UiStatus.success && allChapterViewModel.chapterMap.isNotEmpty ?
                        ShadowDropDown(dropDownItem: allChapterViewModel.chapterMap.keys.toList(), hintText: 'Select Chapter', title: 'Select Chapter', initialValue: '', onChanged: (value) {
                          flashCardQuestionViewModel!.chapterId = allChapterViewModel.chapterMap[value];
                          allTopicsViewModel!.chapterId = flashCardQuestionViewModel!.chapterId;
                          allTopicsViewModel!.fetchTopics();
                        }):
                        allChapterViewModel.uiStatus == UiStatus.loading ?
                        const CustomCard(text: 'Loading...Please wait',title: 'Select Chapter') :
                        allChapterViewModel.uiStatus == UiStatus.success && allChapterViewModel.chapterMap.isNotEmpty ?
                        const CustomCard(text: 'No Chapter Found',title: 'Select Chapter'):
                        const CustomCard(text: 'At First Select Subject',title: 'Select Chapter');
                      },
                    ),
                    SizedBox(height: height * 0.02),
                    Consumer<AllTopicsViewModel>(
                      builder: (context, allTopicsViewModel, child) {
                        return allTopicsViewModel.uiStatus == UiStatus.success && allTopicsViewModel.topicMap.isNotEmpty ?
                        ShadowDropDown(dropDownItem: allTopicsViewModel.topicMap.keys.toList(), hintText: 'Select Topic', title: 'Select Topic', initialValue: '', onChanged: (value) {
                          flashCardQuestionViewModel!.topicId = allTopicsViewModel.topicMap[value];
                        }):
                        allTopicsViewModel.uiStatus == UiStatus.loading ?
                        const CustomCard(text: 'Loading...Please wait',title: 'Select Topic',) : 
                        allTopicsViewModel.uiStatus == UiStatus.success && allTopicsViewModel.topicMap.isEmpty ?
                        const CustomCard(text: 'No Topic Found',title: 'Select Topic'):
                        const CustomCard(text: 'At First Select Chapter',title: 'Select Topic');
                      },
                    ),
                    SizedBox(height: height * 0.05),
                    Image.asset(AppImages.quiz,width: width * 0.4),
                    SizedBox(height: height * 0.05),
                  ],
                ),
              ),
            )
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: width * 0.05,vertical: height * 0.05),
        child: PrimaryButton(
          onPressed: (){
            flashCardQuestionViewModel!.flashCardQuestionOnPressed(context);
          }, 
          title: 'Next',
        ),
      ),
    );
  }
}