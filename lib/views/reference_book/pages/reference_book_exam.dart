import 'package:flutter/material.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/button/primary_button.dart';
import 'package:medijoddha/view_models/exam/exam_view_model.dart';
import 'package:medijoddha/view_models/reference_book/book_reference_question_view_model.dart';
import 'package:medijoddha/views/reference_book/widgets/exam/book_exam_top.dart';
import 'package:medijoddha/views/reference_book/widgets/exam/reference_book_exam_body.dart';
import 'package:provider/provider.dart';

class ReferenceBookExam extends StatefulWidget {
  const ReferenceBookExam({super.key});

  @override
  State<ReferenceBookExam> createState() => _ReferenceBookExamState();
}

class _ReferenceBookExamState extends State<ReferenceBookExam> {

 BookReferenceQuestionViewModel? bookReferenceQuestionViewModel;

  @override
  void didChangeDependencies() {
    bookReferenceQuestionViewModel = Provider.of<BookReferenceQuestionViewModel>(context,listen: false);
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    bookReferenceQuestionViewModel!.clear();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    return Scaffold(
      body: const Column(
        children: [
          BookExamTop(),
          ReferenceBookExamBody(),
        ],
      ),
      bottomNavigationBar: Consumer<ExamViewModel>(
        builder: (context, examViewModel, child) {
          return examViewModel.isExamMode ?
          Padding(
            padding: EdgeInsetsGeometry.symmetric(horizontal: width * 0.05,vertical: height * 0.02),
            child: PrimaryButton(
              onPressed: (){
                
              }, 
              title: 'Submit'
            ),
          ): const SizedBox();
        },
      ),
    );
  }
}