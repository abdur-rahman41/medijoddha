import 'package:flutter/material.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/view_models/program/program_view_model.dart';
import 'package:medijoddha/views/programs/widgets/program_card.dart';
import 'package:medijoddha/views/programs/widgets/program_loading.dart';
import 'package:provider/provider.dart';

class AllProgramBody extends StatefulWidget {
  const AllProgramBody({super.key});

  @override
  State<AllProgramBody> createState() => _AllProgramBodyState();
}

class _AllProgramBodyState extends State<AllProgramBody> {
  
  ProgramViewModel? programViewModel;

  @override
  void didChangeDependencies() {
    programViewModel = Provider.of<ProgramViewModel>(context,listen: false);
    super.didChangeDependencies();
  }

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_){
      programViewModel!.scrollController.addListener(programViewModel!.onMaxScroll);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsetsGeometry.symmetric(horizontal: width * 0.05),
            child: CustomText(text: 'All Programs', color: AppColor.textColor, fontSize: 16, fontWeight: FontWeight.w500),
          ),
          SizedBox(height: height * 0.02),
          Expanded(
            child: Consumer<ProgramViewModel>(
              builder: (context, programViewModel, child) {
                return programViewModel.uiStatus == UiStatus.success && programViewModel.programs.isNotEmpty && programViewModel.programs.first.programs!.isNotEmpty?
                ListView.builder(
                  shrinkWrap: true,
                  controller: programViewModel.scrollController,
                  itemCount: programViewModel.programs.first.programs!.length,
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
                  child: const CustomText(text: 'Currently no program available', color: Colors.red, fontSize: 16, fontWeight: FontWeight.w600),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}