import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/view_models/medical_admission/medical_college_view_model.dart';
import 'package:provider/provider.dart';

class MedicalColleges extends StatefulWidget {
  const MedicalColleges({super.key});

  @override
  State<MedicalColleges> createState() => _MedicalCollegesState();
}

class _MedicalCollegesState extends State<MedicalColleges> {

  MedicalCollegeViewModel? medicalCollegeViewModel;

  @override
  void didChangeDependencies() {
    medicalCollegeViewModel = Provider.of<MedicalCollegeViewModel>(context,listen: false);
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    medicalCollegeViewModel!.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    return Scaffold(
      body: Column(
        children: [
          const CustomTop(title: 'Medical Colleges'),
          Expanded(
            child: medicalCollegeViewModel!.medicalColleges.isNotEmpty && medicalCollegeViewModel!.medicalColleges.first.colleges!.isNotEmpty ?
            ListView.builder(
              shrinkWrap: true,
              itemCount: medicalCollegeViewModel!.medicalColleges.first.colleges!.length,
              padding: EdgeInsets.zero,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: (){
                    medicalCollegeViewModel!.collegeIndex = index;
                    GoRouter.of(context).pushNamed(RouteConstants.medicalCollegeDetails);
                  },
                  child: Container(
                    margin: EdgeInsets.symmetric(horizontal: width * 0.05,vertical: height * 0.01),
                    padding: EdgeInsets.symmetric(horizontal: width * 0.03,vertical: height * 0.02),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(scaleFactor * 5),
                      boxShadow: [
                        BoxShadow(
                          color: AppColor.shadowColor,
                          blurRadius: 5,
                          spreadRadius: 0,
                        )
                      ]
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: CustomText(text: medicalCollegeViewModel!.medicalColleges.first.colleges![index].name.toString(), color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w500),
                        ),
                        SizedBox(width: width * 0.05),
                        Icon(Icons.arrow_forward_ios_rounded,size: scaleFactor * 20,color: AppColor.textColor),
                      ],
                    ),
                  ),
                );
              },
            ) : Center(
              child: Padding(
                padding: EdgeInsetsGeometry.symmetric(horizontal: width * 0.05),
                child: const CustomText(text: 'No medical college found', color: Colors.red, fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    );
  }
}