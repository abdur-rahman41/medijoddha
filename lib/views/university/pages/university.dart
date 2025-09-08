import 'package:flutter/material.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/view_models/university/university_view_model.dart';
import 'package:medijoddha/views/university/widgets/university_body.dart';
import 'package:medijoddha/views/university/widgets/university_details.dart';
import 'package:provider/provider.dart';

class University extends StatefulWidget {
  const University({super.key});

  @override
  State<University> createState() => _UniversityState();
}

class _UniversityState extends State<University> {

  UniversityViewModel? universityViewModel;

  @override
  void didChangeDependencies() {
    universityViewModel = Provider.of<UniversityViewModel>(context,listen: false);
    super.didChangeDependencies();
  }

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_){
      universityViewModel!.fetchUniversies();
    });
    super.initState();
  }

  @override
  void dispose() {
    universityViewModel!.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Column(
        children: [
          CustomTop(title: 'University'),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  UniversityDetails(),
                  UniversityBody(),
                ],
              ),
            )
          ),
        ],
      ),
    );
  }
}