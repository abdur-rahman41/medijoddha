import 'package:flutter/material.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/views/medical_admission/widgets/admission_notice_card.dart';

class MedicalAdmissionNotice extends StatelessWidget {
  const MedicalAdmissionNotice({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const CustomTop(title: 'Admission Notice'),
          Expanded(
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: 10,
              padding: EdgeInsets.zero,
              itemBuilder: (context, index) {
                return const AdmissionNoticeCard(
                  title: 'Medical Admission Notice 2025', 
                  description: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nam dignissim ante sit amet nisi porta mollis.'
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}