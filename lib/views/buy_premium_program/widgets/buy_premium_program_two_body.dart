import 'package:flutter/material.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/button/primary_button.dart';
import 'package:medijoddha/reusable/drop_down/custom_drop_down.dart';
import 'package:medijoddha/reusable/text_field.dart/custom_number_text_field.dart';
import 'package:medijoddha/reusable/text_field.dart/custom_text_field.dart';

class BuyPremiumProgramTwoBody extends StatelessWidget {
  const BuyPremiumProgramTwoBody({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    return Expanded(
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.05),
          child: Column(
            children: [
              CustomTextField(controller: TextEditingController(), hintText: 'Full Name', title: 'Full Name',backgroundColor: const Color.fromRGBO(246, 250, 255, 1)),
              SizedBox(height: height * 0.02),
              CustomDropDown(dropDownItem: const ['Bkash','Nagad'], hintText: 'Method', title: 'Method', initialValue: '',backgroundColor: const Color.fromRGBO(246, 250, 255, 1),  onChanged: (value){}),
              SizedBox(height: height * 0.02),
              CustomTextField(controller: TextEditingController(), hintText: 'Mobile Number', title: 'Mobile Number',backgroundColor: const Color.fromRGBO(246, 250, 255, 1)),
              SizedBox(height: height * 0.02),
              CustomNumberTextField(controller: TextEditingController(), hintText: 'Amount', title: 'Amount',backgroundColor: const Color.fromRGBO(246, 250, 255, 1)),
              SizedBox(height: height * 0.02),
              CustomTextField(controller: TextEditingController(), hintText: 'Transaction ID', title: 'Transaction ID',backgroundColor: const Color.fromRGBO(246, 250, 255, 1)),
              SizedBox(height: height * 0.1),
              PrimaryButton(
                onPressed: (){

                }, 
                title: 'Submit'
              ),
              SizedBox(height: height * 0.02),
            ],
          ),
        ),
      )
    );
  }
}