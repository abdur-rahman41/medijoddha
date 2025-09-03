import 'package:flutter/material.dart';
import 'package:medijoddha/resources/images/app_images.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/views/central_result/widgets/result_card.dart';

class CentralResultBody extends StatelessWidget {
  const CentralResultBody({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    return Expanded(
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: 20,
        padding: EdgeInsets.only(top: height * 0.02),
        itemBuilder: (context, index) {
          return ResultCard(
            exmineeAvatar: AppImages.userAvatarGirl, 
            exmineeName: 'Rashidatul Kobra', 
            position: 'Position: ${(index+1).toString()}',
            mark: '42.5',
          );
        },
      ),
    );
  }
}