import 'package:flutter/material.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/view_models/model_test/model_test_view_model.dart';
import 'package:medijoddha/views/model_test/widgets/test/model_test_body.dart';
import 'package:provider/provider.dart';

class ModelTest extends StatefulWidget {
  const ModelTest({super.key});

  @override
  State<ModelTest> createState() => _ModelTestState();
}

class _ModelTestState extends State<ModelTest> {

  ModelTestViewModel? modelTestViewModel;

  @override
  void didChangeDependencies() {
    modelTestViewModel = Provider.of<ModelTestViewModel>(context,listen: false);
    super.didChangeDependencies();
  }

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_){
      modelTestViewModel!.scrollController.addListener(modelTestViewModel!.onMaxScroll);
      modelTestViewModel!.fetchModelTests();
    });
    super.initState();
  }

  @override
  void dispose() {
    modelTestViewModel!.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Column(
        children: [
          CustomTop(title: 'Model Tests'),
          ModelTestBody(),
        ],
      ),
    );
  }
}