import 'package:flutter/material.dart';
import 'package:flutter_expanded_tile/flutter_expanded_tile.dart';
import 'package:go_router/go_router.dart';
import 'package:medijoddha/core/routes/route_constants.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/data/buy_premium_program_data.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/button/primary_button.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';

class BuyPremiumProgramBody extends StatelessWidget {
  final String title;
  const BuyPremiumProgramBody({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    return Container(
      margin: EdgeInsets.symmetric(horizontal: width * 0.05,vertical: height * 0.01),
      child: ExpandedTile(
        theme: ExpandedTileThemeData(
          headerColor: AppColor.primaryColor,
          contentSeparatorColor: AppColor.box,
          headerPadding: EdgeInsets.symmetric(horizontal: width * 0.05,vertical: height * 0.02),
          headerSplashColor: Colors.transparent,
          contentBackgroundColor: AppColor.box,
          contentPadding: EdgeInsets.symmetric(horizontal: width * 0.03,vertical: height * 0.01),
        ),
        controller: ExpandedTileController(),
        contentseparator: 0,
        trailingRotation: 180,
        trailing: Icon(Icons.keyboard_arrow_down_rounded,size: scaleFactor * 25,color: Colors.white),
        title: CustomText(text: title, color: Colors.white, fontSize: 15, fontWeight: FontWeight.w600),
        content: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: height * 0.02),
            CustomText(text: 'প্যাকেজ ফিঃ ২৯৯৯ টাকা মাত্র ।', color: AppColor.primaryColor, fontSize: 16, fontWeight: FontWeight.w600),
            SizedBox(height: height * 0.02),
            Row(
              children: [
                Icon(Icons.play_arrow,size: scaleFactor * 20,color: AppColor.textColor),
                SizedBox(width: width * 0.03),
                Expanded(
                  child: CustomText(text: 'প্রতি বছরের গড় ফিঃ ২৯৯৯ টাকা মাত্র ।', color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w500),
                ),
              ],
            ),
            Row(
              children: [
                Icon(Icons.play_arrow,size: scaleFactor * 20,color: AppColor.textColor),
                SizedBox(width: width * 0.03),
                Expanded(
                  child: CustomText(text: 'বার্ষিক প্যাকেজের সাপেক্ষে সেভ-২৯৯৭ টাকা ।', color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w500),
                ),
              ],
            ),
            SizedBox(height: height * 0.02),
            CustomText(text: 'Important Dicleration:', color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w600),
            SizedBox(height: height * 0.01),
            CustomText(text: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Aenean in nunc dictum, faucibus ex pharetra, ornare leo. Suspendisse in rutrum nulla, nec aliquet justo. Morbi eget lorem enim. Vestibulum placerat volutpat augue eu gravida. Phasellus tempor erat vitae efficitur porta. Pellentesque at nulla quis eros feugiat ultricies ac quis nisl.', color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w400),
            SizedBox(height: height * 0.02),
            CustomText(text: 'প্যাকেজটিতে আপনি যা যা পাবেনঃ', color: AppColor.primaryColor, fontSize: 15, fontWeight: FontWeight.w600),
            SizedBox(height: height * 0.02),
            ListView.builder(
              shrinkWrap: true,
              itemCount: BuyPremiumProgramData.premiumData.length,
              padding: EdgeInsets.zero,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.only(bottom: height * 0.01),
                  child: Row(
                    children: [
                      Icon(Icons.play_arrow,size: scaleFactor * 20,color: AppColor.textColor),
                      SizedBox(width: width * 0.03),
                      Image.asset(BuyPremiumProgramData.premiumData.keys.elementAt(index),width: width * 0.05),
                      SizedBox(width: width * 0.03),
                      Expanded(
                        child: CustomText(text: BuyPremiumProgramData.premiumData.values.elementAt(index), color: AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                );
              },
            ),
            SizedBox(height: height * 0.02),
            PrimaryButton(
              onPressed: (){
                GoRouter.of(context).pushNamed(RouteConstants.premiumProgramBuySuccessful);
              }, 
              title: 'Pay Now',
            ),
            SizedBox(height: height * 0.02),
          ],
        )
      ),
    );
  }
}