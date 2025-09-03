import 'package:flutter/material.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/views/medical_admission/widgets/medical_college_details_body.dart';

class MedicalCollegeDetails extends StatelessWidget {
  const MedicalCollegeDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Column(
        children: [
          CustomTop(title: 'Medical Details'),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  MedicalCollegeDetailsBody(),
                ],
              ),
            )
          ),
        ],
      ),
    );
  }
}