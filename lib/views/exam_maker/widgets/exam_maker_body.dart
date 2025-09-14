import 'package:flutter/material.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/button/primary_button.dart';
import 'package:medijoddha/reusable/drop_down/shadow_drop_down.dart';
import 'package:medijoddha/reusable/text_field.dart/shadow_number_text_field.dart';
import 'package:medijoddha/view_models/courses/course_view_model.dart';
import 'package:medijoddha/view_models/exam_maker/exam_maker_view_model.dart';
import 'package:medijoddha/view_models/program/program_view_model.dart';
import 'package:medijoddha/view_models/subject/subject_view_model.dart';
import 'package:provider/provider.dart';

class ExamMakerBody extends StatefulWidget {
  const ExamMakerBody({super.key});

  @override
  State<ExamMakerBody> createState() => _ExamMakerBodyState();
}

class _ExamMakerBodyState extends State<ExamMakerBody> {

  ExamMakerViewModel? examMakerViewModel;

  @override
  void didChangeDependencies() {
    examMakerViewModel = Provider.of<ExamMakerViewModel>(context,listen: false);
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    examMakerViewModel!.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    final subjectViewModel = Provider.of<SubjectViewModel>(context,listen: false);
    final courseViewModel = Provider.of<CourseViewModel>(context,listen: false);
    final programViewModel = Provider.of<ProgramViewModel>(context,listen: false);
    return Expanded(
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.05),
          child: Column(
            children: [
              SizedBox(height: height * 0.02),
              ShadowDropDown(dropDownItem: const ['Random Question','Static Question'], hintText: 'Select Question Type', title: 'Select Question Type', initialValue: '', onChanged: examMakerViewModel!.selectQuestionType),
              SizedBox(height: height * 0.02),
              ShadowDropDown(dropDownItem: programViewModel.programMap.keys.toList(), hintText: 'Select Program', title: 'Select Program', initialValue: '', onChanged: examMakerViewModel!.selectProgram),
              SizedBox(height: height * 0.02),
              ShadowDropDown(dropDownItem: subjectViewModel.subjectMap.keys.toList(), hintText: 'Select Subject', title: 'Select Subject', initialValue: '', onChanged: examMakerViewModel!.selectSubject),
              SizedBox(height: height * 0.02),
              ShadowDropDown(dropDownItem: courseViewModel.courseMap.keys.toList(), hintText: 'Select Course', title: 'Select Course', initialValue: '', onChanged: examMakerViewModel!.selectCourse),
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