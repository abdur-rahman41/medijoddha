import 'package:flutter/material.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/view_models/courses/course_view_model.dart';
import 'package:medijoddha/views/course/widgets/course_card.dart';
import 'package:medijoddha/views/course/widgets/course_loading.dart';
import 'package:provider/provider.dart';

class Courses extends StatefulWidget {
  const Courses({super.key});

  @override
  State<Courses> createState() => _CoursesState();
}

class _CoursesState extends State<Courses> {

  CourseViewModel? courseViewModel;

  @override
  void didChangeDependencies() {
    courseViewModel = Provider.of<CourseViewModel>(context,listen: false);
    super.didChangeDependencies();
  }

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_){
      courseViewModel!.fetchCourses();
      courseViewModel!.scrollController.addListener(courseViewModel!.onMaxScroll);
    });
    super.initState();
  }

  @override
  void dispose() {
    courseViewModel!.clear();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    double width = Screen.screenWidth(context);
    final courseViewModel = Provider.of<CourseViewModel>(context,listen: false);
    return Scaffold(
      body: Column(
        children: [
          CustomTop(title: courseViewModel.programName),
          Expanded(
            child: Consumer<CourseViewModel>(
              builder: (context, courseViewModel, child) {
                return courseViewModel.uiStatus == UiStatus.success && courseViewModel.courses.isNotEmpty && courseViewModel.courses.first.courses!.isNotEmpty ?
                ListView.builder(
                  shrinkWrap: true,
                  itemCount: courseViewModel.courses.first.courses!.length,
                  padding: EdgeInsets.zero,
                  controller: courseViewModel.scrollController,
                  itemBuilder: (context, index) {
                    return CourseCard(
                      index: index, 
                      courseId: courseViewModel.courses.first.courses![index].id!,
                      courseImage: courseViewModel.courses.first.courses![index].image.toString(), 
                      courseName: courseViewModel.courses.first.courses![index].name.toString(), 
                      details: courseViewModel.courses.first.courses![index].shortDes.toString(),
                    );
                  },
                ) : courseViewModel.uiStatus == UiStatus.loading ?
                const CourseLoading() :
                Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                    child: const CustomText(text: 'No Course Found In This Program', color: Colors.red, fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}