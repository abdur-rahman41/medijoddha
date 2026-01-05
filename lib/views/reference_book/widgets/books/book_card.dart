import 'package:flutter/material.dart';
import 'package:medijoddha/model/practice_exam/practice_exam_model.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/views/exam/widgets/mode/live/exam_mode_dialog.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/view_models/constant/id_view_model.dart';
import 'package:medijoddha/view_models/practice_exam/practice_exam_view_model.dart';
import 'package:provider/provider.dart';

class BookCard extends StatelessWidget {
  final int index;
  final int bookId;
  final String bookName;
  final String bookImage;
  const BookCard({super.key, required this.index, required this.bookId, required this.bookName, required this.bookImage});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    final idViewModel = Provider.of<IdViewModel>(context, listen: false);
    final practiceExamViewModel = Provider.of<PracticeExamViewModel>(context,listen: false);
    return GestureDetector(
      onTap: (){
        PracticeExamId practiceExamId = PracticeExamId(
          subjectId: idViewModel.subjectId,
          chapterId: idViewModel.chapterId,
          topicId: idViewModel.topicsId,
          isBoard: false,
          totalQuestion: 5,
        );
        examModeDialog(
          context, 
          () async{
            final navigator = Navigator.of(context);
            await practiceExamViewModel.fetchQuestionsOnPressed(context, practiceExamId);
            navigator.pop();
          },
        );
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: width * 0.05,vertical: height * 0.01),
        padding: EdgeInsets.symmetric(horizontal: width * 0.05,vertical: height * 0.02),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(scaleFactor * 5),
          boxShadow: const[
            BoxShadow(
              color: Color.fromRGBO(0, 0, 0, 0.25),
              blurRadius: 5,
              spreadRadius: 0,
            )
          ]
        ),
        child: Row(
          children: [
            Expanded(
              child: CustomText(text: bookName, color: (index%2==0) ? const Color.fromRGBO(99, 138, 22, 1) : const Color.fromRGBO(3, 104, 140, 1), fontSize: 16, fontWeight: FontWeight.w600),
            ),
            SizedBox(width: width * 0.05),
            Container(
              width: width * 0.15,
              color: Colors.transparent,
              child: Image.network(bookImage,width: width * 0.16),
            ),
          ],
        )
      ),
    );
  }
}