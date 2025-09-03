import 'package:flutter/material.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/views/medical_admission/widgets/medical_information_body.dart';

class MedicalAdmissionInformation extends StatelessWidget {
  const MedicalAdmissionInformation({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Column(
        children: [
          CustomTop(title: 'Medical Admission Information'),
          MedicalInformationBody(),
        ],
      ),
    );
  }
}