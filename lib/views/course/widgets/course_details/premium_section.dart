import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/data/premium_data.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/button/secondary_button.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/views/course/widgets/course_details/section_card.dart';

class PremiumSection extends StatelessWidget {
  const PremiumSection({super.key});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    return Container(
      margin: EdgeInsets.symmetric(horizontal: width * 0.05,vertical: height * 0.01),
      padding: EdgeInsets.symmetric(horizontal: width * 0.05,vertical: height * 0.01),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(scaleFactor * 5),
        boxShadow: const[
          BoxShadow(
            color: Color.fromRGBO(0, 0, 0, 0.25),
            blurRadius: 5,
            spreadRadius: 0,
          )
        ]
      ),
      child: Column(
        children: [
          SizedBox(height: height * 0.02),
          Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    CustomText(text: 'Premium Section', color: AppColor.primaryColor, fontSize: 16, fontWeight: FontWeight.w600),
                    SizedBox(width: width * 0.03),
                    Container(
                      color: AppColor.primaryColor,
                      padding: EdgeInsets.all(scaleFactor * 3),
                      child: Icon(Icons.lock,color: Colors.white,size: scaleFactor * 15)
                    ),
                  ],
                ),
              ),
              SizedBox(width: width * 0.05),
              SecondaryButton(
                onPressed: (){
                  GoRouter.of(context).pushNamed(RouteConstants.buyPremiumProgram);
                }, 
                title: 'Buy Now',
              ),
            ],
          ),
          SizedBox(height: height * 0.02),
          ListView.builder(
            shrinkWrap: true,
            itemCount: PremiumData.premiumPlan.length,
            padding: EdgeInsets.zero,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  if(index==0){

                  }else if(index==1){
                    GoRouter.of(context).pushNamed(RouteConstants.askQuestion);
                  }else if(index==2){
                    GoRouter.of(context).pushNamed(RouteConstants.topicWiseQuestion);
                  }else if(index==3){
                    GoRouter.of(context).pushNamed(RouteConstants.examMaker);
                  }else if(index==4){
                    GoRouter.of(context).pushNamed(RouteConstants.suggetionGroup);
                  }else if(index==5){
                    GoRouter.of(context).pushNamed(RouteConstants.centralResult);
                  }else if(index==6){
                    GoRouter.of(context).pushNamed(RouteConstants.centralQuestionArchieve);
                  }else if(index==7){
                    GoRouter.of(context).pushNamed(RouteConstants.searchAnyTopic);
                  }
                },
                child: SectionCard(
                  imageUrl: PremiumData.premiumPlan.keys.elementAt(index), 
                  title: PremiumData.premiumPlan.values.elementAt(index),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}