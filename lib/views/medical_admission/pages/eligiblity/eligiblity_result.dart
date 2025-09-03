import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/reusable/widgets/custom_top.dart';

class EligiblityResult extends StatelessWidget {
  const EligiblityResult({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    return Scaffold(
      body: Column(
        children: [
          const CustomTop(title: 'Eligiblity Result'),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: height * 0.02),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: width * 0.05),
                    padding: EdgeInsetsDirectional.symmetric(horizontal: width * 0.03,vertical: height * 0.02),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(scaleFactor * 5),
                      boxShadow: [
                        BoxShadow(
                          color: AppColor.shadowColor,
                          blurRadius: 3,
                          spreadRadius: 0,
                        ),
                      ],
                    ),
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: 4,
                      padding: EdgeInsets.zero,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: EdgeInsets.only(bottom: height * 0.01),
                          child: Row(
                            children: [
                              Icon((index%2==0) ? Icons.check_box : Icons.star,color: (index%2==0) ? const Color.fromRGBO(22, 198, 12, 1) : AppColor.primaryColor,size: scaleFactor * 25),
                              SizedBox(width: width * 0.03),
                              Expanded(
                                child: CustomText(text: 'তোমার বিভাগের জন্য দেশে মোট ৪২ টি পাবলিক ভর্তি পরীক্ষা অনুষ্ঠিত হয়, যেখানে মোট আসন ৭২৪৩৭ টি।', color: AppColor.textColor, fontSize: 15, fontWeight: FontWeight.w500),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            )
          ),
        ],
      ),
    );
  }
}