import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/view_models/reference_book/book_reference_question_view_model.dart';
import 'package:medijoddha/views/reference_book/widgets/exam/book_question_options.dart';
import 'package:provider/provider.dart';

class BookExamCard extends StatelessWidget {
  final int index;
  const BookExamCard({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    final bookReferenceQuestionViewModel = Provider.of<BookReferenceQuestionViewModel>(context,listen: false);
    var question = bookReferenceQuestionViewModel.questions.first.questions![index];
    return Container(
      width: width,
      margin: EdgeInsets.symmetric(vertical: height * 0.02,horizontal: width * 0.05),
      padding: EdgeInsets.symmetric(horizontal: width * 0.05,vertical: height * 0.02),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(scaleFactor * 5),
        boxShadow: const[
          BoxShadow(
            color: Color.fromRGBO(0, 0, 0, 0.25),
            blurRadius: 5,
            spreadRadius: 0,
          ),
        ]
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: CustomText(text: 'Question: ${index+1}/${bookReferenceQuestionViewModel.questions.first.questions!.length}', color: AppColor.primaryColor, fontSize: 12, fontWeight: FontWeight.w500),
              ),
              SizedBox(width: width * 0.05),
              CustomText(text: 'MediJoddha', color: AppColor.primaryColor, fontSize: 12, fontWeight: FontWeight.w600),
            ],
          ),
          SizedBox(height: height * 0.02),
          CustomText(text: question.question.toString(), color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w600),
          SizedBox(height: height * 0.02),
          (question.image != null)?
          Column(
            children: [
              Image.network(question.image,width: width),
              SizedBox(height: height * 0.02),
            ],
          ): const SizedBox(),
          BookQuestionOptions(slNo: 1,questionId: question.id!, text: question.option1 ?? ''),
          BookQuestionOptions(slNo: 2,questionId: question.id!, text: question.option2 ?? ''),
          BookQuestionOptions(slNo: 3,questionId: question.id!, text: question.option3 ?? ''),
          BookQuestionOptions(slNo: 4,questionId: question.id!, text: question.option4 ?? ''),
          BookQuestionOptions(slNo: 5,questionId: question.id!, text: question.option5 ?? ''),
        ],
      ),
    );
  }
}