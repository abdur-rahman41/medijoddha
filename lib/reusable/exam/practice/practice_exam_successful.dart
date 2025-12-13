import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/button/primary_button.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/reusable/widgets/app_logo.dart';
import 'package:medijoddha/view_models/practice_exam/practice_exam_submit_view_model.dart';
import 'package:medijoddha/view_models/profile/student_profile_view_model.dart';
import 'package:provider/provider.dart';

class PracticeExamSuccessful extends StatelessWidget {
  const PracticeExamSuccessful({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    final practiceExamSubmitViewModel = Provider.of<PracticeExamSubmitViewModel>(context,listen: false);
    final studentProfileViewModel = Provider.of<StudentProfileViewModel>(context,listen: false);
    return PopScope(
      canPop: false,
      child: Scaffold(
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.05),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: height * 0.1),
                const Center(child: AppLogo(fontSize: 27)),
                SizedBox(height: height * 0.05),
                Container(
                  padding: EdgeInsets.all(scaleFactor * 10),
                  decoration: BoxDecoration(
                    color: AppColor.primaryColor,
                    shape: BoxShape.circle,
                  ),
                  child: Container(
                    padding: EdgeInsets.all(scaleFactor * 30),
                    decoration: const BoxDecoration(
                      color: Color.fromRGBO(15, 70, 154, 1),
                      shape: BoxShape.circle,
                    ),
                    child: Column(
                      children: [
                        const CustomText(text: 'Your Score', color: Colors.white, fontSize: 18, fontWeight: FontWeight.w600),
                        SizedBox(height: height * 0.01),
                        CustomText(text: '${num.parse((practiceExamSubmitViewModel.rightAnswer - (practiceExamSubmitViewModel.wrongAnswer * practiceExamSubmitViewModel.negativeMarkPercentage)).toStringAsFixed(2))}/${practiceExamSubmitViewModel.totalQuestion}', color: Colors.white, fontSize: 18, fontWeight: FontWeight.w600),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: height * 0.05),
                CustomText(text: 'Congratulations!', color: AppColor.primaryColor, fontSize: 27, fontWeight: FontWeight.w600),
                SizedBox(height: height * 0.01),
                CustomText(text: 'Great job, ${studentProfileViewModel.profile.first.user!.fullName ?? ''}! You\nDid It.', color: AppColor.textColor, fontSize: 18, fontWeight: FontWeight.w500,textAlign: TextAlign.center),
                SizedBox(height: height * 0.1),
                GestureDetector(
                  onTap: (){
                    GoRouter.of(context).pushNamed(RouteConstants.practiceExamSolveSheet);
                  },
                  child: Container(
                    width: width,
                    padding: EdgeInsets.symmetric(vertical: height * 0.015),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(scaleFactor * 8),
                      boxShadow: const [
                        BoxShadow(
                          color: Color.fromRGBO(0, 0, 0, 0.25),
                          blurRadius: 5,
                          spreadRadius: 0,
                        )
                      ]
                    ),
                    child: Text(
                      'view Result',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        fontSize: scaleFactor * 20,
                        fontWeight: FontWeight.w600,
                        color: AppColor.textColor,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: height * 0.02),
                PrimaryButton(
                  onPressed: (){
                    GoRouter.of(context).goNamed(RouteConstants.rootpage);
                  }, 
                  title: 'Back To Home',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}