import 'package:flutter/material.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/views/buy_premium_program/widgets/buy_premium_program_body.dart';

class BuyPremiumProgram extends StatelessWidget {
  const BuyPremiumProgram({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Column(
        children: [
          CustomTop(title: 'Buy Premium'),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  BuyPremiumProgramBody(title: '4 বছর মেয়াদী প্রিমিয়াম প্যাকেজ'),
                  BuyPremiumProgramBody(title: '2 বছর মেয়াদী প্রিমিয়াম প্যাকেজ'),
                  BuyPremiumProgramBody(title: '6 বছর মেয়াদী প্রিমিয়াম প্যাকেজ'),
                  BuyPremiumProgramBody(title: '1 বছর মেয়াদী প্রিমিয়াম প্যাকেজ'),
                ],
              ),
            )
          ),
        ],
      ),
    );
  }
}