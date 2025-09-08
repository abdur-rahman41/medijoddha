import 'package:flutter/material.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/view_models/university/university_view_model.dart';
import 'package:medijoddha/views/university/widgets/university_card.dart';
import 'package:medijoddha/views/university/widgets/university_loading.dart';
import 'package:provider/provider.dart';

class UniversityBody extends StatelessWidget {
  const UniversityBody({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    return Consumer<UniversityViewModel>(
      builder: (context, universityViewModel, child) {
        return universityViewModel.uiStatus == UiStatus.success && universityViewModel.universities.isNotEmpty && universityViewModel.universities.first.universities!.isNotEmpty ?
        ListView.builder(
          shrinkWrap: true,
          itemCount: universityViewModel.universities.first.universities!.length,
          padding: EdgeInsets.zero,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            return UniversityCard(
              universityId: universityViewModel.universities.first.universities![index].id!,
              universityName: universityViewModel.universities.first.universities![index].name.toString(),
            );
          },
        ) : universityViewModel.uiStatus == UiStatus.loading ?
        const UniversityLoading() :
        Center(
          child: Padding(
            padding: EdgeInsetsGeometry.symmetric(horizontal: width * 0.05,vertical: height * 0.1),
            child: const CustomText(text: 'No University Content Found Right Now', color: Colors.red, fontSize: 16, fontWeight: FontWeight.w600),
          ),
        );
      },
    );
  }
}