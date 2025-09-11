import 'package:flutter/material.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/button/primary_button.dart';
import 'package:medijoddha/reusable/text_field.dart/shadow_multiline_text_field.dart';
import 'package:medijoddha/reusable/text_field.dart/shadow_text_field.dart';
import 'package:medijoddha/reusable/widgets/custom_image_picker.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/view_models/doubt_clear_question/doubt_clear_question_view_model.dart';
import 'package:provider/provider.dart';

class AskQuestion extends StatefulWidget {
  const AskQuestion({super.key});

  @override
  State<AskQuestion> createState() => _AskQuestionState();
}

class _AskQuestionState extends State<AskQuestion> {

  DoubtClearQuestionViewModel?  doubtClearQuestionViewModel;

  @override
  void didChangeDependencies() {
    doubtClearQuestionViewModel = Provider.of<DoubtClearQuestionViewModel>(context,listen: false);
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    doubtClearQuestionViewModel!.clear();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    return Scaffold(
      body: Column(
        children: [
          const CustomTop(title: 'Ask Any Question'),
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.05),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    ShadowTextField(controller: doubtClearQuestionViewModel!.name, hintText: 'Name', title: 'Name'),
                    SizedBox(height: height * 0.02),
                    ShadowMultilineTextField(controller: doubtClearQuestionViewModel!.question, hintText: 'Your Question', title: 'Your Question'),
                    SizedBox(height: height * 0.02),
                    CustomImagePicker(title: 'Image',imagePickerService: doubtClearQuestionViewModel!.image),
                    SizedBox(height: height * 0.05),
                    PrimaryButton(
                      onPressed: (){
                        doubtClearQuestionViewModel!.addDoubtQuestionOnPressed(context);
                      }, 
                      title: 'Submit',
                    ),
                    SizedBox(height: height * 0.02),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}