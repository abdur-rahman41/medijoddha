import 'package:flutter/material.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/view_models/topics/topics_view_model.dart';
import 'package:medijoddha/views/topic/widgets/topics_body.dart';
import 'package:provider/provider.dart';

class Topics extends StatefulWidget {
  const Topics({super.key});

  @override
  State<Topics> createState() => _TopicsState();
}

class _TopicsState extends State<Topics> {

  TopicsViewModel? topicsViewModel;

  @override
  void didChangeDependencies() {
    topicsViewModel = Provider.of<TopicsViewModel>(context,listen: false);
    super.didChangeDependencies();
  }

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_){
      topicsViewModel!.fetchTopics();
      topicsViewModel!.scrollController.addListener(topicsViewModel!.onMaxScroll);
    });
    super.initState();
  }

  @override
  void dispose() {
    topicsViewModel!.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Column(
        children: [
         CustomTop(title: 'Topics'),
         TopicsBody(),
        ],
      ),
    );
  }
}