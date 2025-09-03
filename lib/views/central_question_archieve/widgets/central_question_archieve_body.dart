import 'package:flutter/material.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/views/central_question_archieve/widgets/archieve_question_card.dart';

class CentralQuestionArchieveBody extends StatelessWidget {
  const CentralQuestionArchieveBody({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    return Expanded(
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: 10,
        padding: EdgeInsets.only(top: height * 0.02),
        itemBuilder: (context, index) {
          return const ArchieveQuestionCard(
            date: 'May 25, 2025', 
            subjectName: 'Botany', 
            details: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Cras hendrerit malesuada tempor. Pellentesque habitant morbi tristique senectus et netus et malesuada fames ac turpis egestas. Curabitur quis sollicitudin ante. Aenean elementum nunc sit amet aliquam vulputate. Duis ultrices vehicula augue, a imperdiet turpis tempor in. Nullam sed condimentum tortor, quis feugiat purus. Nunc massa diam, malesuada vitae dapibus at, auctor malesuada mauris. Proin rhoncus, dui ac aliquam mattis, felis urna aliquam urna, quis blandit augue quam a magna. Pellentesque non venenatis metus. Suspendisse tristique efficitur pellentesque. Aliquam luctus nisl eu ligula vehicula lacinia. Fusce feugiat massa dolor. Ut convallis lorem eu euismod condimentum. Mauris mattis tortor tristique porttitor vehicula. Donec vel luctus nulla.',
          );
        },
      ),
    );
  }
}