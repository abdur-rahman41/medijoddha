import 'package:flutter/material.dart';
import 'package:medijoddha/views/home/widgets/banner/homepage_banner.dart';
import 'package:medijoddha/views/home/widgets/program/homepage_programs.dart';
import 'package:medijoddha/views/home/widgets/top/homepage_top.dart';
import 'package:medijoddha/views/home/widgets/top/live_exam_card.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Column(
        children: [
          HomepageTop(),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  HomepageBanner(),
                  LiveExamCard(),
                  HomepagePrograms(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}