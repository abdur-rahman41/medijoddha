import 'package:flutter/material.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';
import 'package:medijoddha/view_models/medical_admission/medical_notice_view_model.dart';
import 'package:medijoddha/views/medical_admission/widgets/admission_notice_card.dart';
import 'package:provider/provider.dart';

class MedicalAdmissionNotice extends StatefulWidget {
  const MedicalAdmissionNotice({super.key});

  @override
  State<MedicalAdmissionNotice> createState() => _MedicalAdmissionNoticeState();
}

class _MedicalAdmissionNoticeState extends State<MedicalAdmissionNotice> {

  MedicalNoticeViewModel? medicalNoticeViewModel;

  @override
  void didChangeDependencies() {
    medicalNoticeViewModel = Provider.of<MedicalNoticeViewModel>(context,listen: false);
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    medicalNoticeViewModel!.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double width = Screen.screenWidth(context);
    return Scaffold(
      body: Column(
        children: [
          const CustomTop(title: 'Admission Notice'),
          Expanded(
            child: medicalNoticeViewModel!.uiStatus == UiStatus.success && medicalNoticeViewModel!.notices.isNotEmpty && medicalNoticeViewModel!.notices.first.notices!.isNotEmpty ?
            ListView.builder(
              shrinkWrap: true,
              itemCount: medicalNoticeViewModel!.notices.first.notices!.length,
              padding: EdgeInsets.zero,
              itemBuilder: (context, index) {
                var notice = medicalNoticeViewModel!.notices.first.notices![index];
                return AdmissionNoticeCard(
                  index: index,
                  title: notice.title.toString(), 
                  description: notice.description.toString(),
                  image: notice.image ?? '',
                  date: notice.updatedAt!.split('T')[0],
                );
              },
            ): Center(
              child: Padding(
                padding: EdgeInsetsGeometry.symmetric(horizontal: width * 0.05),
                child: const CustomText(text: 'No notification found right now.', color: Colors.red, fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    );
  }
}