import 'package:flutter/material.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/views/central_question_archieve/widgets/central_question_archieve_body.dart';
import 'package:medijoddha/views/central_question_archieve/widgets/central_question_archieve_search.dart';

class CentralQuestionArchieve extends StatelessWidget {
  const CentralQuestionArchieve({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Column(
        children: [
          CustomTop(title: 'Central Question Archieve'),
          CentralQuestionArchieveSearch(),
          CentralQuestionArchieveBody(),
        ],
      ),
    );
  }
}