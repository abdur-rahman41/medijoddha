import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';

class PasswordTextField extends StatefulWidget {
  final TextEditingController controller;
  final String hintText;
  final String title;
  final dynamic backgroundColor;
  final dynamic isHintTextVisible;
  const PasswordTextField({super.key, required this.controller, required this.hintText,required this.title, this.backgroundColor, this.isHintTextVisible});

  @override
  State<PasswordTextField> createState() => _PasswordTextFieldState();
}

class _PasswordTextFieldState extends State<PasswordTextField> {

  bool obSecure = true;

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scalefactor = width/Screen.designWidth;
    return Column(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(text: widget.title, color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w500),
            SizedBox(height: height * 0.01),
            Container(
              decoration: BoxDecoration(
                color: (widget.backgroundColor == null) ? const Color.fromRGBO(255, 255, 255, 1) : widget.backgroundColor,
                borderRadius: BorderRadius.circular(scalefactor * 8),
                border: Border.all(color: AppColor.primaryColor),
              ),
              child: TextFormField(
                controller: widget.controller,
                validator: (value) {
                  if(value!.isEmpty){
                    return '${widget.hintText} can not be empty';
                  }
                  return null;
                },
                style: GoogleFonts.poppins(
                  fontSize: scalefactor * 16,
                  fontWeight: FontWeight.w400,
                  color: AppColor.textColor,
                ),
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                obscureText: obSecure,
                obscuringCharacter: '•',
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.symmetric(horizontal: width * 0.03),
                  suffixIcon: GestureDetector(
                    onTap: (){
                      setState(() {
                        obSecure = !obSecure;
                      });
                    },
                    child: Icon(obSecure ? Icons.visibility : Icons.visibility_off, size: scalefactor * 20,color: AppColor.primaryColor),
                  ),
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
        ),
      ],
    );
  }
}