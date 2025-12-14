import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/model/topics/topics_model.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/view_models/constant/id_view_model.dart';
import 'package:medijoddha/view_models/reference_book/book_reference_question_view_model.dart';
import 'package:provider/provider.dart';

class TopicsCard extends StatelessWidget {
  final int index;
  final Topics topics;
  const TopicsCard({super.key, required this.index, required this.topics});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    final idViewModel = Provider.of<IdViewModel>(context,listen: false);
    final bookReferenceQuestionViewModel = Provider.of<BookReferenceQuestionViewModel>(context,listen: false);
    return GestureDetector(
      onTap: (){
        idViewModel.topicsId = topics.id;
        bookReferenceQuestionViewModel.topicId = topics.id;
        GoRouter.of(context).pushNamed(RouteConstants.referenceBook);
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(text: topics.name.toString(), color: (index%2==0) ? const Color.fromRGBO(99, 138, 22, 1) : const Color.fromRGBO(3, 104, 140, 1), fontSize: 16, fontWeight: FontWeight.w600),
                  SizedBox(height: height * 0.005),
                  CustomText(text: topics.title.toString(), color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w700),
                  SizedBox(height: height * 0.005),
                  CustomText(text: topics.shortDes.toString(), color: AppColor.boxText, fontSize: 13, fontWeight: FontWeight.w400,maxLine: 3,textOverflow: TextOverflow.ellipsis),
                ],
              )
            ),
            SizedBox(width: width * 0.05),
            topics.image != null ?
            Container(
              width: width * 0.15,
              color: Colors.transparent,
              child: Image.network(topics.image.toString(),width: width * 0.16),
            ) : const SizedBox(),
          ],
        )
      ),
    );
  }
}