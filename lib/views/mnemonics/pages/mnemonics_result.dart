import 'package:flutter/material.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/views/mnemonics/widgets/mnemonics_result_body.dart';

class MnemonicsResult extends StatelessWidget {
  const MnemonicsResult({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Column(
        children: [
          CustomTop(title: 'Mnemonics'),
          MnemonicsResultBody(),
        ],
      ),
    );
  }
}