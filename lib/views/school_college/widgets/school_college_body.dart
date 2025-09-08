import 'package:flutter/material.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/view_models/school_college/school_college_view_model.dart';
import 'package:medijoddha/views/school_college/widgets/school_college_card.dart';
import 'package:medijoddha/views/school_college/widgets/school_college_loading.dart';
import 'package:provider/provider.dart';

class SchoolCollegeBody extends StatelessWidget {
  const SchoolCollegeBody({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    return Consumer<SchoolCollegeViewModel>(
      builder: (context, schoolCollegeViewModel, child) {
        return schoolCollegeViewModel.uiStatus == UiStatus.success && schoolCollegeViewModel.schoolAndColleges.isNotEmpty && schoolCollegeViewModel.schoolAndColleges.first.schoolColleges!.isNotEmpty ?
        ListView.builder(
          shrinkWrap: true,
          itemCount: schoolCollegeViewModel.schoolAndColleges.first.schoolColleges!.length,
          padding: EdgeInsets.zero,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            return SchoolCollegeCard(
              schoolCollegeId: schoolCollegeViewModel.schoolAndColleges.first.schoolColleges![index].id!,
              schoolCollegeName: schoolCollegeViewModel.schoolAndColleges.first.schoolColleges![index].name.toString(),
            );
          },
        ) : schoolCollegeViewModel.uiStatus == UiStatus.loading ?
        const SchoolCollegeLoading() :
        Center(
          child: Padding(
            padding: EdgeInsetsGeometry.symmetric(horizontal: width * 0.05,vertical: height * 0.1),
            child: const CustomText(text: 'No School/College Content Found Right Now', color: Colors.red, fontSize: 16, fontWeight: FontWeight.w600),
          ),
        );
      },
    );
  }
}