import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/view_models/contact_us/contact_us_view_model.dart';
import 'package:provider/provider.dart';

class ContactUsBody extends StatefulWidget {
  const ContactUsBody({super.key});

  @override
  State<ContactUsBody> createState() => _ContactUsBodyState();
}

class _ContactUsBodyState extends State<ContactUsBody> {

  ContactUsViewModel? contactUsViewModel;

  @override
  void didChangeDependencies() {
    contactUsViewModel = Provider.of<ContactUsViewModel>(context,listen: false);
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    contactUsViewModel!.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    final contactUsViewModel = Provider.of<ContactUsViewModel>(context,listen: false);
    return Expanded(
      child: ListView.builder(
        shrinkWrap: true,
        padding: EdgeInsets.zero,
        itemCount: contactUsViewModel.contacts.first.contacts!.length,
        itemBuilder: (context, index) {
          return Container(
            margin: EdgeInsets.only(bottom: height * 0.02, left: width * 0.05, right: width * 0.05),
            padding: EdgeInsets.symmetric(horizontal: width * 0.05,vertical: height * 0.02),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: AppColor.shadowColor,
                  blurRadius: 2,
                  spreadRadius: 0,
                ),
              ]
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  children: [
                    Icon(CupertinoIcons.mail, size: scaleFactor * 25, color: AppColor.boxText),
                    SizedBox(width: width * 0.03),
                    CustomText(text: contactUsViewModel.contacts.first.contacts![index].email ?? '', color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w500),
                  ],
                ),
                SizedBox(height: height * 0.01),
                Wrap(
                  children: [
                    Icon(CupertinoIcons.phone, size: scaleFactor * 25, color: AppColor.boxText),
                    SizedBox(width: width * 0.03),
                    CustomText(text: contactUsViewModel.contacts.first.contacts![index].mobileNumber ?? '', color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w500),
                  ],
                ),
                SizedBox(height: height * 0.01),
                Wrap(
                  children: [
                    Icon(Icons.location_on_outlined, size: scaleFactor * 25, color: AppColor.boxText),
                    SizedBox(width: width * 0.03),
                    CustomText(text: contactUsViewModel.contacts.first.contacts![index].address ?? '', color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w500),
                  ],
                )
              ],
            ),
          );
        },
      ),
    );
  }
}