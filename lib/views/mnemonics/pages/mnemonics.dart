import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/resources/url/api_endpoints.dart';
import 'package:medijoddha/reusable/drop_down/shadow_drop_down.dart';
import 'package:medijoddha/reusable/widgets/custom_card.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/view_models/chapter/all_chapter_view_model.dart';
import 'package:medijoddha/view_models/courses/course_view_model.dart';
import 'package:medijoddha/view_models/mnemonics/mnemonics_view_model.dart';
import 'package:medijoddha/view_models/subject/all_subject_view_model.dart';
import 'package:medijoddha/view_models/topics/all_topics_view_model.dart';
import 'package:provider/provider.dart';

class Mnemonics extends StatefulWidget {
  const Mnemonics({super.key});

  @override
  State<Mnemonics> createState() => _MnemonicsState();
}

class _MnemonicsState extends State<Mnemonics> {

  MnemonicsViewModel? mnemonicsViewModel;
  CourseViewModel? courseViewModel;
  AllSubjectViewModel? allSubjectViewModel;
  AllChapterViewModel? allChapterViewModel;
  AllTopicsViewModel? allTopicsViewModel;

  @override
  void didChangeDependencies() {
    mnemonicsViewModel = Provider.of<MnemonicsViewModel>(context,listen: false);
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
    mnemonicsViewModel!.clear();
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
    double scaleFactor = width/Screen.designWidth;
    return Scaffold(
      body: Column(
        children: [
          const CustomTop(title: 'Mnemonics'),
          Expanded(
            child: DefaultTabController(
              length: 3, 
              child: Column(
                children: [
                  TabBar(
                    indicatorColor: AppColor.primaryColor,
                    indicatorSize: TabBarIndicatorSize.label,
                    labelColor: AppColor.primaryColor,
                    unselectedLabelColor: const Color.fromRGBO(155, 155, 155, 1),
                    labelStyle: GoogleFonts.poppins(
                      fontSize: scaleFactor * 14,
                      fontWeight: FontWeight.w600,
                      color: AppColor.primaryColor,
                    ),
                    unselectedLabelStyle: GoogleFonts.poppins(
                      fontSize: scaleFactor * 14,
                      fontWeight: FontWeight.w600,
                      color: AppColor.textColor,
                    ),
                    dividerColor: const Color.fromRGBO(217, 217, 217, 1),
                    onTap: (value) {
                      
                    },
                    tabs: const [
                      Tab(text: 'Subject'),
                      Tab(text: 'Chapter'),
                      Tab(text: 'Topic'),
                    ],
                  ),
                  Expanded(
                    child: TabBarView(
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: height * 0.02,horizontal: width * 0.05),
                          child: Column(
                            children: [
                              Consumer<CourseViewModel>(
                                builder: (context, courseViewModel, child) {
                                  return courseViewModel.uiStatus == UiStatus.success && courseViewModel.courseMap.isNotEmpty ?
                                  ShadowDropDown(dropDownItem: courseViewModel.courseMap.keys.toList(), hintText: 'Select Course', title: 'Select Course', initialValue: '', onChanged: (value) {
                                    allSubjectViewModel!.courseId = courseViewModel.courseMap[value];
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
                                    int subjectId = allSubjectViewModel.subjectMap[value]!;
                                    mnemonicsViewModel!.mnemonicsOnPressed(context, subjectId, ApiEndpoints.subjectMnemonics);
                                  }):
                                  allSubjectViewModel.uiStatus == UiStatus.loading ?
                                  const CustomCard(text: 'Loading...Please wait',title: 'Select Subject',) : 
                                  (allSubjectViewModel.uiStatus == UiStatus.success && allSubjectViewModel.subjectMap.isEmpty) ?
                                  const CustomCard(text: 'No Subject Found',title: 'Select Subject'):
                                  const CustomCard(text: 'At First Select Course',title: 'Select Subject');
                                },
                              ),
                              SizedBox(height: height * 0.02),
                            ],
                          )
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: height * 0.02,horizontal: width * 0.05),
                          child: Column(
                            children: [
                              Consumer<CourseViewModel>(
                                builder: (context, courseViewModel, child) {
                                  return courseViewModel.uiStatus == UiStatus.success && courseViewModel.courseMap.isNotEmpty ?
                                  ShadowDropDown(dropDownItem: courseViewModel.courseMap.keys.toList(), hintText: 'Select Course', title: 'Select Course', initialValue: '', onChanged: (value) {
                                    allSubjectViewModel!.courseId = courseViewModel.courseMap[value];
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
                                    allChapterViewModel!.subjectId = allSubjectViewModel.subjectMap[value];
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
                                    int chapterId = allChapterViewModel.chapterMap[value]!;
                                    mnemonicsViewModel!.mnemonicsOnPressed(context, chapterId, ApiEndpoints.chapterMnemonics);
                                  }):
                                  allChapterViewModel.uiStatus == UiStatus.loading ?
                                  const CustomCard(text: 'Loading...Please wait',title: 'Select Chapter') :
                                  allChapterViewModel.uiStatus == UiStatus.success && allChapterViewModel.chapterMap.isNotEmpty ?
                                  const CustomCard(text: 'No Chapter Found',title: 'Select Chapter'):
                                  const CustomCard(text: 'At First Select Subject',title: 'Select Chapter');
                                },
                              ),
                              SizedBox(height: height * 0.02),
                            ],
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: height * 0.02,horizontal: width * 0.05),
                          child: Column(
                            children: [
                              Consumer<CourseViewModel>(
                                builder: (context, courseViewModel, child) {
                                  return courseViewModel.uiStatus == UiStatus.success && courseViewModel.courseMap.isNotEmpty ?
                                  ShadowDropDown(dropDownItem: courseViewModel.courseMap.keys.toList(), hintText: 'Select Course', title: 'Select Course', initialValue: '', onChanged: (value) {
                                    allSubjectViewModel!.courseId = courseViewModel.courseMap[value];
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
                                    allChapterViewModel!.subjectId = allSubjectViewModel.subjectMap[value];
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
                                    allTopicsViewModel!.chapterId = allChapterViewModel.chapterMap[value];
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
                                    int topicId = allTopicsViewModel.topicMap[value]!;
                                    mnemonicsViewModel!.mnemonicsOnPressed(context, topicId, ApiEndpoints.topicMnemonics);
                                  }):
                                  allTopicsViewModel.uiStatus == UiStatus.loading ?
                                  const CustomCard(text: 'Loading...Please wait',title: 'Select Topic',) : 
                                  allTopicsViewModel.uiStatus == UiStatus.success && allTopicsViewModel.topicMap.isEmpty ?
                                  const CustomCard(text: 'No Topic Found',title: 'Select Topic'):
                                  const CustomCard(text: 'At First Select Chapter',title: 'Select Topic');
                                },
                              ),
                              SizedBox(height: height * 0.02),
                            ],
                          ),
                        ),
                      ]
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      // bottomNavigationBar: Padding(
      //   padding: EdgeInsetsGeometry.symmetric(horizontal: width * 0.05,vertical: height * 0.05),
      //   child: PrimaryButton(
      //     onPressed: (){
      //       GoRouter.of(context).pushNamed(RouteConstants.mnemonicsResult);
      //     }, 
      //     title: 'Next',
      //   ),
      // ),
    );
  }
}