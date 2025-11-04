import 'package:flutter/material.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/view_models/model_test/model_test_view_model.dart';
import 'package:medijoddha/views/model_test/widgets/test/model_test_card.dart';
import 'package:medijoddha/views/model_test/widgets/test/model_test_loading.dart';
import 'package:provider/provider.dart';

class LiveExamBody extends StatelessWidget {
  const LiveExamBody({super.key});

  @override
  Widget build(BuildContext context) {
    double width = Screen.screenWidth(context);
    return Expanded(
      child: Consumer<ModelTestViewModel>(
        builder: (context, modelTestViewModel, child) {
          return modelTestViewModel.uiStatus == UiStatus.success && modelTestViewModel.modelTests.isNotEmpty && modelTestViewModel.modelTests.first.modelTests!.isNotEmpty ?
          ListView.builder(
            shrinkWrap: true,
            controller: modelTestViewModel.scrollController,
            itemCount: modelTestViewModel.modelTests.first.modelTests!.length,
            padding: EdgeInsets.zero,
            itemBuilder: (context, index) {
              return (modelTestViewModel.modelTests.first.modelTests![index].typeName.toString().toLowerCase() == 'live exam') ?
              ModelTestCard(
                modelTestId: modelTestViewModel.modelTests.first.modelTests![index].id!,
                title: modelTestViewModel.modelTests.first.modelTests![index].title.toString(),
                subTitle: modelTestViewModel.modelTests.first.modelTests![index].typeName.toString(),
              ) : const SizedBox();
            },
          ) : modelTestViewModel.uiStatus == UiStatus.loading ?
          const ModelTestLoading() :
          Center(
            child: Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: width * 0.05),
              child: const CustomText(text: 'No Live Exam Found Right Now', color: Colors.red, fontSize: 16, fontWeight: FontWeight.w600),
            ),
          );
        },
      ),
    );
  }
}