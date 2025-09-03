import 'package:flutter/material.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/views/buy_premium_program/widgets/buy_premium_program_two_body.dart';

class BuyPremiumProgramTwo extends StatelessWidget {
  const BuyPremiumProgramTwo({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Column(
        children: [
          CustomTop(title: ''),
          BuyPremiumProgramTwoBody(),
        ],
      ),
    );
  }
}