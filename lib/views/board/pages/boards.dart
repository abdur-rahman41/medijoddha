import 'package:flutter/material.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/view_models/board/board_view_model.dart';
import 'package:medijoddha/views/board/widgets/board_body.dart';
import 'package:medijoddha/views/board/widgets/board_details.dart';
import 'package:provider/provider.dart';

class Boards extends StatefulWidget {
  const Boards({super.key});

  @override
  State<Boards> createState() => _BoardsState();
}

class _BoardsState extends State<Boards> {

  BoardViewModel? boardViewModel;

  @override
  void didChangeDependencies() {
    boardViewModel = Provider.of<BoardViewModel>(context,listen: false);
    super.didChangeDependencies();
  }

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_){
      boardViewModel!.fetchBoards();
    });
    super.initState();
  }

  @override
  void dispose() {
    boardViewModel!.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Column(
        children: [
          CustomTop(title: 'Boards'),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  BoardDetails(),
                  BoardBody(),
                ],
              ),
            )
          ),
        ],
      ),
    );
  }
}