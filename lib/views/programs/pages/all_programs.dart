import 'package:flutter/material.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/views/programs/widgets/all_program_body.dart';

class AllPrograms extends StatelessWidget {
  const AllPrograms({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Column(
        children: [
          CustomTop(title: 'All Programs'),
          AllProgramBody(),
        ],
      ),
    );
  }
}