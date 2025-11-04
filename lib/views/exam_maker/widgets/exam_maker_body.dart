import 'package:flutter/material.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/button/primary_button.dart';
import 'package:medijoddha/reusable/drop_down/shadow_drop_down.dart';
import 'package:medijoddha/reusable/text_field.dart/shadow_number_text_field.dart';
import 'package:medijoddha/reusable/widgets/custom_card.dart';
import 'package:medijoddha/view_models/courses/course_view_model.dart';
import 'package:medijoddha/view_models/exam_maker/exam_maker_view_model.dart';
import 'package:medijoddha/view_models/program/program_view_model.dart';
import 'package:medijoddha/view_models/subject/all_subject_view_model.dart';
import 'package:provider/provider.dart';

class ExamMakerBody extends StatefulWidget {
  const ExamMakerBody({super.key});

  @override
  State<ExamMakerBody> createState() => _ExamMakerBodyState();
}

class _ExamMakerBodyState extends State<ExamMakerBody> {

  ExamMakerViewModel? examMakerViewModel;
  ProgramViewModel? programViewModel;
  CourseViewModel? courseViewModel;
  AllSubjectViewModel? allSubjectViewModel;

  @override
  void didChangeDependencies() {
    examMakerViewModel = Provider.of<ExamMakerViewModel>(context,listen: false);
    courseViewModel = Provider.of<CourseViewModel>(context,listen: false);
    allSubjectViewModel = Provider.of<AllSubjectViewModel>(context,listen: false);
    programViewModel = Provider.of<ProgramViewModel>(context,listen: false);
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    examMakerViewModel!.clear();
    courseViewModel!.clear();
    allSubjectViewModel!.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    return Expanded(
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.05),
          child: Column(
            children: [
              SizedBox(height: height * 0.02),
              ShadowDropDown(dropDownItem: const ['Random Question','Static Question'], hintText: 'Select Question Type', title: 'Select Question Type', initialValue: '', onChanged: examMakerViewModel!.selectQuestionType),
              SizedBox(height: height * 0.02),
              ShadowDropDown(dropDownItem: programViewModel!.programMap.keys.toList(), hintText: 'Select Program', title: 'Select Program', initialValue: '', onChanged: (value) {
                examMakerViewModel!.programName = value;
                courseViewModel!.programId = programViewModel!.programMap[value];
                courseViewModel!.fetchAllCourseByProgramId();
              }),
              SizedBox(height: height * 0.02),
              Consumer<CourseViewModel>(
                builder: (context, courseViewModel, child) {
                  return courseViewModel.uiStatus == UiStatus.success && courseViewModel.courseMap.isNotEmpty ?
                  ShadowDropDown(dropDownItem: courseViewModel.courseMap.keys.toList(), hintText: 'Select Course', title: 'Select Course', initialValue: '', onChanged: (value) {
                    examMakerViewModel!.courseName = value;
                    allSubjectViewModel!.courseId = courseViewModel.courseMap[value];
                    allSubjectViewModel!.fetchAllSubjects();
                  }):
                  courseViewModel.uiStatus == UiStatus.loading ?
                  const CustomCard(text: 'Loading...Please wait',title: 'Select Course',) : 
                  (courseViewModel.uiStatus == UiStatus.success && courseViewModel.courseMap.isEmpty) ?
                  const CustomCard(text: 'No Course Found',title: 'Select Course'):
                  const CustomCard(text: 'At First Select Program',title: 'Select Course');
                },
              ),
              SizedBox(height: height * 0.02),
              Consumer<AllSubjectViewModel>(
                builder: (context, allSubjectViewModel, child) {
                  return allSubjectViewModel.uiStatus == UiStatus.success && allSubjectViewModel.subjectMap.isNotEmpty ?
                  ShadowDropDown(dropDownItem: allSubjectViewModel.subjectMap.keys.toList(), hintText: 'Select Subject', title: 'Select Subject', initialValue: '', onChanged: (value) {
                    examMakerViewModel!.subjectName = value;
                  }):
                  allSubjectViewModel.uiStatus == UiStatus.loading ?
                  const CustomCard(text: 'Loading...Please wait',title: 'Select Subject',) : 
                  (allSubjectViewModel.uiStatus == UiStatus.success && allSubjectViewModel.subjectMap.isEmpty) ?
                  const CustomCard(text: 'No Subject Found',title: 'Select Subject'):
                  const CustomCard(text: 'At First Select Course',title: 'Select Subject');
                },
              ),
              SizedBox(height: height * 0.02),
              ShadowNumberTextField(controller: examMakerViewModel!.numberOfQuestions, hintText: 'Number Of Question', title: 'Number Of Question'),
              SizedBox(height: height * 0.02),
              ShadowNumberTextField(controller: examMakerViewModel!.duration, hintText: 'Exam Duration(minute)', title: 'Exam Duration(minute)'),
              SizedBox(height: height * 0.1),
              PrimaryButton(
                onPressed: () {
                  examMakerViewModel!.makeExamOnPressed(context);
                }, 
                title: 'Start Exam',
              ),
            ],
          ),
        ),
      )
    );
  }
}