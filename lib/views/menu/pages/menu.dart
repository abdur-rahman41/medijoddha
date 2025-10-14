import 'package:flutter/material.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/views/menu/widgets/free_section.dart';
import 'package:medijoddha/views/menu/widgets/premium_section.dart';

class Menu extends StatelessWidget {
  const Menu({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Column(
        children: [
          CustomTop(title: 'Program Menu'),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  FreeSection(),
                  PremiumSection(),
                ],
              ),
            )
          ),
        ],
      ),
    );
  }
}