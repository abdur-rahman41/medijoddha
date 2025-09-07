import 'package:flutter/material.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/view_models/board/board_view_model.dart';
import 'package:medijoddha/views/board/widgets/boards_card.dart';
import 'package:medijoddha/views/board/widgets/boards_loading.dart';
import 'package:provider/provider.dart';

class BoardBody extends StatelessWidget {
  const BoardBody({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    return Consumer<BoardViewModel>(
      builder: (context, boardViewModel, child) {
        return boardViewModel.uiStatus == UiStatus.success && boardViewModel.boards.isNotEmpty && boardViewModel.boards.first.boards!.isNotEmpty ?
        ListView.builder(
          shrinkWrap: true,
          itemCount: boardViewModel.boards.first.boards!.length,
          padding: EdgeInsets.zero,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            return BoardsCard(
              boardId: boardViewModel.boards.first.boards![index].id!,
              boardName: boardViewModel.boards.first.boards![index].name.toString(),
            );
          },
        ) : boardViewModel.uiStatus == UiStatus.loading ?
        const BoardsLoading() :
        Center(
          child: Padding(
            padding: EdgeInsetsGeometry.symmetric(horizontal: width * 0.05,vertical: height * 0.1),
            child: const CustomText(text: 'No Boards Content Found Right Now', color: Colors.red, fontSize: 16, fontWeight: FontWeight.w600),
          ),
        );
      },
    );
  }
}