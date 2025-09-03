import 'package:flutter/material.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/views/suggetion_group/widgets/suggetion_group_body.dart';

class SuggetionGroup extends StatelessWidget {
  const SuggetionGroup({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Column(
        children: [
          CustomTop(title: 'Suggetion Group'),
          SuggetionGroupBody(),
        ],
      ),
    );
  }
}