import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';


class ShadowDropDown extends StatefulWidget {
  final String hintText;
  final String title;
  final dynamic initialValue;
  final ValueChanged<String?> onChanged;
  final List<String> dropDownItem;
  final dynamic backgroundColor;
  const ShadowDropDown({super.key, required this.dropDownItem, required this.hintText, required this.title,required this.initialValue, required this.onChanged, this.backgroundColor});

  @override
  State<ShadowDropDown> createState() => _ShadowDropDownState();
}

class _ShadowDropDownState extends State<ShadowDropDown> {

  String dropDownValue = '';
  
  @override
  void initState() {
    if(widget.initialValue != null){
      dropDownValue = widget.initialValue;
    }
    super.initState();
  }
  
  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    if(!widget.dropDownItem.contains(dropDownValue) || widget.initialValue == null){
      dropDownValue = '';
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(text: widget.title, color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w500),
        SizedBox(height: height * 0.01),
        Container(
          padding: EdgeInsets.symmetric(horizontal: width * 0.03),
          decoration: BoxDecoration(
            color: (widget.backgroundColor == null) ? const Color.fromRGBO(255, 255, 255, 1): widget.backgroundColor,
            borderRadius: BorderRadius.circular(scaleFactor * 8),
            boxShadow: const [
              BoxShadow(
                color: Color.fromRGBO(0, 0, 0, 0.25),
                blurRadius: 3,
                spreadRadius: 0,
              )
            ]
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton(
              hint: Text(widget.hintText,
                style: GoogleFonts.poppins(
                  fontSize: scaleFactor * 14,
                  fontWeight: FontWeight.w400,
                  color: AppColor.boxText,
                ),
              ),
              value: (dropDownValue.isEmpty) ? null : dropDownValue,
              icon: Icon(Icons.keyboard_arrow_down,size: scaleFactor * 25,color: AppColor.boxText),
              isExpanded: true,
              dropdownColor: Colors.white,
              items: widget.dropDownItem.map((item){
                return DropdownMenuItem(
                  value: item,
                  child: Text(item,
                    style: GoogleFonts.poppins(
                      fontSize: scaleFactor * 14,
                      fontWeight: FontWeight.w400,
                      color: AppColor.textColor,
                    ),
                  ),
                );
              }).toList(),
              onChanged: (value) {
                dropDownValue = value!;
                setState(() {
                  widget.onChanged(value);
                });
              },
            )
          ),
        ),
      ],
    );
  }
}