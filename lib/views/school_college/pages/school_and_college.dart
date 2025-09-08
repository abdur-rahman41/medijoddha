import 'package:flutter/material.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/view_models/school_college/school_college_view_model.dart';
import 'package:medijoddha/views/school_college/widgets/school_college_body.dart';
import 'package:medijoddha/views/school_college/widgets/school_college_details.dart';
import 'package:provider/provider.dart';

class SchoolAndCollege extends StatefulWidget {
  const SchoolAndCollege({super.key});

  @override
  State<SchoolAndCollege> createState() => _SchoolAndCollegeState();
}

class _SchoolAndCollegeState extends State<SchoolAndCollege> {

  SchoolCollegeViewModel? schoolCollegeViewModel;

  @override
  void didChangeDependencies() {
    schoolCollegeViewModel = Provider.of<SchoolCollegeViewModel>(context,listen: false);
    super.didChangeDependencies();
  }

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_){
      schoolCollegeViewModel!.fetchSchoolCollege();
    });
    super.initState();
  }

  @override
  void dispose() {
    schoolCollegeViewModel!.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Column(
        children: [
          CustomTop(title: 'School And College'),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SchoolCollegeDetails(),
                  SchoolCollegeBody(),
                ],
              ),
            )
          ),
        ],
      ),
    );
  }
}