import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/view_models/medical_admission/medical_admission_process_view_model.dart';
import 'package:provider/provider.dart';

class MedicalAdmissionProcess extends StatefulWidget {
  const MedicalAdmissionProcess({super.key});

  @override
  State<MedicalAdmissionProcess> createState() => _MedicalAdmissionProcessState();
}

class _MedicalAdmissionProcessState extends State<MedicalAdmissionProcess> {

  MedicalAdmissionProcessViewModel? medicalAdmissionProcessViewModel;

  @override
  void didChangeDependencies() {
    medicalAdmissionProcessViewModel = Provider.of<MedicalAdmissionProcessViewModel>(context,listen: false);
    super.didChangeDependencies();
  }

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_){
      medicalAdmissionProcessViewModel!.scrollController.addListener(medicalAdmissionProcessViewModel!.onMaxScroll);
    });
    super.initState();
  }

  @override
  void dispose() {
    medicalAdmissionProcessViewModel!.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CustomTop(title: 'Admission Process'),
          Expanded(
            child: ListView.builder(
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              controller: medicalAdmissionProcessViewModel!.scrollController,
              itemCount: medicalAdmissionProcessViewModel!.process.first.admissionProcesses!.length,
              itemBuilder: (context, index) {
                var medicalProcess = medicalAdmissionProcessViewModel!.process.first.admissionProcesses![index];
                return Padding(
                  padding: EdgeInsets.only(left: width * 0.05,right: width * 0.05,bottom: height * 0.02),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(text: medicalProcess.title.toString(), color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w400),
                      medicalProcess.image != null ?
                      Column(
                        children: [
                          SizedBox(height: height * 0.02),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(scaleFactor * 5),
                            child: Image.network(medicalProcess.image.toString(),width: width),
                          ),
                        ],
                      ): const SizedBox(),
                      SizedBox(height: height * 0.02),
                      CustomText(text: 'Description', color: AppColor.textColor, fontSize: 16, fontWeight: FontWeight.w600),
                      SizedBox(height: height * 0.02),
                      CustomText(text: medicalProcess.description.toString(), color: AppColor.boxText, fontSize: 14, fontWeight: FontWeight.w400),
                      SizedBox(height: height * 0.02),
                    ],
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}