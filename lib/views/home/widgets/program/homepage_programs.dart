import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/view_models/program/program_view_model.dart';
import 'package:medijoddha/views/programs/widgets/program_card.dart';
import 'package:medijoddha/views/programs/widgets/program_loading.dart';
import 'package:provider/provider.dart';

class HomepagePrograms extends StatefulWidget {
  const HomepagePrograms({super.key});

  @override
  State<HomepagePrograms> createState() => _HomepageProgramsState();
}

class _HomepageProgramsState extends State<HomepagePrograms> {

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_){
      final programViewModel = Provider.of<ProgramViewModel>(context,listen: false);
      if(programViewModel.uiStatus != UiStatus.success){
        programViewModel.fetchPrograms();
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.only(left: width * 0.05,right: width * 0.05),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomText(text: 'Programs', color: AppColor.textColor, fontSize: 16, fontWeight: FontWeight.w500),
              GestureDetector(
                onTap: (){
                  GoRouter.of(context).pushNamed(RouteConstants.allProgram);
                },
                child: CustomText(text: 'See All', color: AppColor.primaryColor, fontSize: 13, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
        SizedBox(height: height * 0.02),
        Consumer<ProgramViewModel>(
          builder: (context, programViewModel, child) {
            return programViewModel.uiStatus == UiStatus.success && programViewModel.programs.first.programs!.isNotEmpty ?
            ListView.builder(
              shrinkWrap: true,
              itemCount: programViewModel.programs.first.programs!.length >= 4 ? 4 : programViewModel.programs.first.programs!.length,
              padding: EdgeInsets.zero,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return ProgramCard(
                  programId: programViewModel.programs.first.programs![index].id!,
                  programName: programViewModel.programs.first.programs![index].name.toString(),
                  programType: programViewModel.programs.first.programs![index].title.toString(),
                  details: programViewModel.programs.first.programs![index].shortDes.toString(),
                );
              },
            ) : programViewModel.uiStatus == UiStatus.loading ?
            const ProgramLoading() :
            Padding(
              padding: EdgeInsetsGeometry.symmetric(vertical: height * 0.05),
              child: CustomText(text: 'Currently no program available ${programViewModel.message}', color: Colors.red, fontSize: 16, fontWeight: FontWeight.w600),
            );
          },
        ),
      ],
    );
  }
}