import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';

class CentralQuestionArchieveSearch extends StatelessWidget {
  const CentralQuestionArchieveSearch({super.key});

  @override
  Widget build(BuildContext context) {
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    return Row(
      children: [
        Expanded(
          child: Container(
            width: width,
            margin: EdgeInsets.symmetric(horizontal: width * 0.05),
            decoration: BoxDecoration(
              color: const Color.fromRGBO(255, 255, 255, 1),
              borderRadius: BorderRadius.circular(scaleFactor * 8),
              border: Border.all(color: AppColor.primaryColor),
            ),
            child: TextFormField(
              controller: TextEditingController(),
              style: GoogleFonts.poppins(
                fontSize: scaleFactor * 14,
                fontWeight: FontWeight.w400,
                color: AppColor.textColor,
              ),
              decoration: InputDecoration(
                isDense: true,
                hintText: 'Topic/Subject',
                suffixIcon: Icon(Icons.search,color: AppColor.textColor,size: scaleFactor * 20),
                hintStyle: GoogleFonts.poppins(
                  fontSize: scaleFactor * 14,
                  fontWeight: FontWeight.w400,
                  color: AppColor.boxText,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(scaleFactor * 16),
                  borderSide: const BorderSide(
                    color: Colors.transparent,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(scaleFactor * 16),
                  borderSide: const BorderSide(
                    color: Colors.transparent,
                  ),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(scaleFactor * 16),
                  borderSide: const BorderSide(
                    color: Colors.transparent,
                  ),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(scaleFactor * 16),
                  borderSide: const BorderSide(
                    color: Colors.transparent,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}