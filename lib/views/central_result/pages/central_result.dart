import 'package:flutter/material.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/views/central_result/widgets/central_result_body.dart';

class CentralResult extends StatelessWidget {
  const CentralResult({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Column(
        children: [
          CustomTop(title: 'Central Result'),
          CentralResultBody(),
        ],
      ),
    );
  }
}