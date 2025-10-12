import 'package:flutter/material.dart';
import 'package:flutter_flip_card/flipcard/flip_card.dart';
import 'package:flutter_flip_card/modal/flip_side.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/view_models/flashcard/flash_card_question_view_model.dart';
import 'package:provider/provider.dart';

class FlashCardBox extends StatefulWidget {
  final String marks;
  final String negativeMark;
  final int timeSecond;
  final int testYear;
  final String testTitle;
  const FlashCardBox({super.key, required this.marks, required this.negativeMark, required this.timeSecond, required this.testYear, required this.testTitle});

  @override
  State<FlashCardBox> createState() => _FlashCardBoxState();
}

class _FlashCardBoxState extends State<FlashCardBox> {

  FlashCardQuestionViewModel? flashCardQuestionViewModel;

  @override
  void didChangeDependencies() {
    flashCardQuestionViewModel = Provider.of<FlashCardQuestionViewModel>(context,listen: false);
    super.didChangeDependencies();
  }

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_){
      flashCardQuestionViewModel!.countdownController(widget.timeSecond);
      flashCardQuestionViewModel!.start();
    });
    super.initState();
  }

  @override
  void dispose() {
    flashCardQuestionViewModel!.disposeTimer();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(height: height * 0.05),
          Consumer<FlashCardQuestionViewModel>(
            builder: (context, flashCardQuestionViewModel, child) {
              return CustomText(text: flashCardQuestionViewModel.formattedTime, color: Colors.red, fontSize: 24, fontWeight: FontWeight.w700);
            },
          ),
          SizedBox(height: height * 0.05),
          FlipCard(
            rotateSide: RotateSide.top,
            onTapFlipping: true,
            axis: FlipAxis.vertical,
            controller: flashCardQuestionViewModel!.flipCardController,
            frontWidget: Container(
              width: width,
              margin: EdgeInsets.symmetric(horizontal: width * 0.05),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(scaleFactor * 8),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.shade200,
                    spreadRadius: 2,
                    blurRadius: 2,
                  ),
                ],
              ),
              child: Column(
                children: [
                  Container(
                    width: width,
                    padding: EdgeInsets.symmetric(horizontal: width * 0.03,vertical: height * 0.02),
                    decoration: BoxDecoration(
                      color: AppColor.primaryColor,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(scaleFactor * 8),
                        topRight: Radius.circular(scaleFactor * 8),
                      ),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: CustomText(text: widget.testTitle, color: Colors.white, fontSize: 14, fontWeight: FontWeight.w400),
                        ),
                        SizedBox(width: width * 0.03),
                        CustomText(text: widget.testYear.toString(), color: Colors.white, fontSize: 12, fontWeight: FontWeight.w400),
                      ],
                    ),
                  ),
                  SizedBox(height: height * 0.02),
                  CustomText(text: 'Question will be placed here', color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w400),
                  SizedBox(height: height * 0.02),
                ],
              ),
            ),
            backWidget: Container(
              width: width,
              margin: EdgeInsets.symmetric(horizontal: width * 0.05),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(scaleFactor * 8),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.shade200,
                    spreadRadius: 2,
                    blurRadius: 2,
                  ),
                ],
              ),
              child: Column(
                children: [
                  Container(
                    width: width,
                    padding: EdgeInsets.symmetric(horizontal: width * 0.03,vertical: height * 0.02),
                    decoration: BoxDecoration(
                      color: AppColor.primaryColor,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(scaleFactor * 8),
                        topRight: Radius.circular(scaleFactor * 8),
                      ),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: CustomText(text: widget.testTitle, color: Colors.white, fontSize: 14, fontWeight: FontWeight.w400),
                        ),
                        SizedBox(width: width * 0.03),
                        CustomText(text: widget.testYear.toString(), color: Colors.white, fontSize: 12, fontWeight: FontWeight.w400),
                      ],
                    ),
                  ),
                  SizedBox(height: height * 0.02),
                  CustomText(text: 'Answer will be placed here', color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w400),
                  SizedBox(height: height * 0.02),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}