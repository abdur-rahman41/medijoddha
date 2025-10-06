import 'package:flutter/material.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/view_models/subject/subject_view_model.dart';
import 'package:medijoddha/views/subject/widgets/subject_card.dart';
import 'package:medijoddha/views/subject/widgets/subject_loading.dart';
import 'package:provider/provider.dart';

class Subjects extends StatefulWidget {
  const Subjects({super.key});

  @override
  State<Subjects> createState() => _SubjectsState();
}

class _SubjectsState extends State<Subjects> {

  SubjectViewModel? subjectViewModel;

  @override
  void didChangeDependencies() {
    subjectViewModel = Provider.of<SubjectViewModel>(context,listen: false);
    super.didChangeDependencies();
  }

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_){
      subjectViewModel!.fetchSubjects();
    });
    super.initState();
  }

  @override
  void dispose() {
    subjectViewModel!.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double width = Screen.screenWidth(context);
    final subjectViewModel = Provider.of<SubjectViewModel>(context,listen: false);
    return Scaffold(
      body: Column(
        children: [
          CustomTop(title: subjectViewModel.courseName),
          Expanded(
            child: Consumer<SubjectViewModel>(
              builder: (context, subjectViewModel, child) {
                return subjectViewModel.uiStatus == UiStatus.success && subjectViewModel.subjects.isNotEmpty && subjectViewModel.subjects.first.subjects!.isNotEmpty ?
                ListView.builder(
                  shrinkWrap: true,
                  itemCount: subjectViewModel.subjects.first.subjects!.length,
                  padding: EdgeInsets.zero,
                  itemBuilder: (context, index) {
                    return SubjectCard(
                      index: index, 
                      subjectId: subjectViewModel.subjects.first.subjects![index].subjectId!,
                      subjectImage: subjectViewModel.subjects.first.subjects![index].subjectImage.toString(), 
                      subjectName: subjectViewModel.subjects.first.subjects![index].subjectName.toString(), 
                      subjectTitle: subjectViewModel.subjects.first.subjects![index].subjectTitle.toString(),
                      details: subjectViewModel.subjects.first.subjects![index].subjectShortDes.toString(),
                    );
                  },
                ) : subjectViewModel.uiStatus == UiStatus.loading ?
                const SubjectLoading() :
                Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                    child: const CustomText(text: 'No subject Found In This Course', color: Colors.red, fontSize: 16, fontWeight: FontWeight.w600),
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