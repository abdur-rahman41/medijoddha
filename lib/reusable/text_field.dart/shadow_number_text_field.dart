import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';

class ShadowNumberTextField extends StatefulWidget {
  final TextEditingController controller;
  final String hintText;
  final String title;
  final dynamic backgroundColor;
  final dynamic isHintTextVisible;
  const ShadowNumberTextField({super.key, required this.controller, required this.hintText,required this.title, this.backgroundColor, this.isHintTextVisible});

  @override
  State<ShadowNumberTextField> createState() => _ShadowNumberTextFieldState();
}

class _ShadowNumberTextFieldState extends State<ShadowNumberTextField> {

  bool obSecure = true;

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scalefactor = width/Screen.designWidth;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(text: widget.title, color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w500),
        SizedBox(height: height * 0.01),
        Container(
          decoration: BoxDecoration(
            color: (widget.backgroundColor == null) ? const Color.fromRGBO(255, 255, 255, 1) : widget.backgroundColor,
            borderRadius: BorderRadius.circular(scalefactor * 8),
            boxShadow: const [
              BoxShadow(
                color: Color.fromRGBO(0, 0, 0, 0.25),
                blurRadius: 3,
                spreadRadius: 0,
              )
            ]
          ),
          child: TextFormField(
            controller: widget.controller,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            validator: (value) {
              if(value!.isEmpty){
                return '${widget.hintText} can not be empty';
              }
              return null;
            },
            style: GoogleFonts.poppins(
              fontSize: scalefactor * 14,
              fontWeight: FontWeight.w400,
              color: AppColor.textColor,
            ),
            decoration: InputDecoration(
              isDense: true,
              hintText: widget.hintText,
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