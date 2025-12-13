import 'package:flutter/material.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:pie_chart/pie_chart.dart';

examReportBottomSheet(BuildContext context){
  double height = Screen.screenHeight(context);
  double width = Screen.screenWidth(context);
  double scaleFactor = width/Screen.designWidth;
  return showModalBottomSheet(
    context: context, 
    builder: (context) {
      return Container(
        width: width,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(scaleFactor * 15),
            topLeft: Radius.circular(scaleFactor * 15),
          )
        ),
        padding: EdgeInsets.symmetric(horizontal: width * 0.05,vertical: height * 0.02),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: height * 0.02),
              Row(
                children: [
                  Expanded(
                    child: CustomText(text: 'Details', color: AppColor.textColor, fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                  SizedBox(width: width * 0.03),
                  GestureDetector(
                    onTap: (){
                      Navigator.pop(context);
                    },
                    child: Icon(Icons.clear,size: scaleFactor * 20,color: AppColor.textColor),
                  ),
                ],
              ),
              SizedBox(height: height * 0.02),
              CustomText(text: 'Total Answered: 152', color: AppColor.primaryColor, fontSize: 12, fontWeight: FontWeight.w600),
              SizedBox(height: height * 0.005),
              const CustomText(text: 'Correct Answered: 120', color: Colors.green, fontSize: 12, fontWeight: FontWeight.w600),
              SizedBox(height: height * 0.005),
              const CustomText(text: 'Wrong Answered: 32', color: Colors.red, fontSize: 12, fontWeight: FontWeight.w600),
              SizedBox(height: height * 0.005),
              const CustomText(text: 'Skipped: 65', color: Colors.deepPurple, fontSize: 12, fontWeight: FontWeight.w600),
              SizedBox(height: height * 0.05),
              PieChart(
                dataMap: const {
                  'Correct' : 120,
                  'Wrong' : 32,
                  'Skipped' : 65,
                },
                animationDuration: const Duration(milliseconds: 800),
                chartLegendSpacing: 32,
                chartRadius: MediaQuery.of(context).size.width / 3.2,
                colorList: const [
                  Colors.green,
                  Colors.red,
                  Colors.deepPurple,
                ],
                initialAngleInDegree: 0,
                chartType: ChartType.disc,
                ringStrokeWidth: 32,
                centerText: "Report",
                legendOptions: const LegendOptions(
                  showLegendsInRow: false,
                  legendPosition: LegendPosition.right,
                  showLegends: true,
                  legendShape: BoxShape.circle,
                  legendTextStyle: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                chartValuesOptions: const ChartValuesOptions(
                  showChartValueBackground: true,
                  showChartValues: true,
                  showChartValuesInPercentage: false,
                  showChartValuesOutside: false,
                  decimalPlaces: 1,
                ),
              )
            ],
          ),
        ),
      );
    },
  );
}