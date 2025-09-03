import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';

class SearchTopicBar extends StatelessWidget {
  const SearchTopicBar({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scalefactor = width/Screen.designWidth;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(text: 'Topic Name', color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w500),
        SizedBox(height: height * 0.02),
        Container(
          decoration: BoxDecoration(
            color:  const Color.fromRGBO(255, 255, 255, 1),
            borderRadius: BorderRadius.circular(scalefactor * 8),
            boxShadow: const [
              BoxShadow(
                color: Color.fromRGBO(0, 0, 0, 0.25),
                blurRadius: 3,
                spreadRadius: 0,
              ),
            ],
          ),
          child: TextFormField(
            controller: TextEditingController(),
            style: GoogleFonts.poppins(
              fontSize: scalefactor * 14,
              fontWeight: FontWeight.w400,
              color: AppColor.textColor,
            ),
            decoration: InputDecoration(
              isDense: true,
              suffixIcon: Icon(Icons.search,size: scalefactor * 20,color: AppColor.boxText),
              hintText: 'Topic Name',
              hintStyle: GoogleFonts.poppins(
                fontSize: scalefactor * 14,
                fontWeight: FontWeight.w400,
                color: AppColor.boxText,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(scalefactor * 16),
                borderSide: const BorderSide(
                  color: Colors.transparent,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(scalefactor * 16),
                borderSide: const BorderSide(
                  color: Colors.transparent,
                ),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(scalefactor * 16),
                borderSide: const BorderSide(
                  color: Colors.transparent,
                ),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(scalefactor * 16),
                borderSide: const BorderSide(
                  color: Colors.transparent,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}