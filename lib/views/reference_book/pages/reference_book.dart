import 'package:flutter/material.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/view_models/reference_book/reference_book_view_model.dart';
import 'package:medijoddha/view_models/topics/topics_view_model.dart';
import 'package:medijoddha/views/reference_book/widgets/books/reference_book_body.dart';
import 'package:provider/provider.dart';

class ReferenceBook extends StatefulWidget {
  const ReferenceBook({super.key});

  @override
  State<ReferenceBook> createState() => _ReferenceBookState();
}

class _ReferenceBookState extends State<ReferenceBook> {
  
  TopicsViewModel? topicsViewModel;
  ReferenceBookViewModel? referenceBookViewModel;

  @override
  void didChangeDependencies() {
    topicsViewModel = Provider.of<TopicsViewModel>(context,listen: false);
    referenceBookViewModel = Provider.of<ReferenceBookViewModel>(context,listen: false);
    super.didChangeDependencies();
  }

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_){
      referenceBookViewModel!.fetchreferenceBook(topicsViewModel!.subjectId!);
    });
    super.initState();
  }

  @override
  void dispose() {
    referenceBookViewModel!.clear();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Column(
        children: [
          CustomTop(title: 'Reference Book'),
          ReferenceBookBody(),
        ],
      ),
    );
  }
}