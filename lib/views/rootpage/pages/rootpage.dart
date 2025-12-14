import 'package:flutter/material.dart';
import 'package:medijoddha/data/status/ui_status.dart';
import 'package:medijoddha/resources/color/app_color.dart';
import 'package:medijoddha/resources/responsive/screen.dart';
import 'package:medijoddha/reusable/text/custom_text.dart';
import 'package:medijoddha/view_models/favourite/favourite_view_model.dart';
import 'package:medijoddha/views/buy_premium_program/pages/buy_premium_program.dart';
import 'package:medijoddha/views/home/page/homepage.dart';
import 'package:medijoddha/views/more/pages/more.dart';
import 'package:medijoddha/views/profile/pages/student/my_profile.dart';
import 'package:provider/provider.dart';

class Rootpage extends StatefulWidget {
  const Rootpage({super.key});

  @override
  State<Rootpage> createState() => _RootpageState();
}

class _RootpageState extends State<Rootpage> {
  
  int currentIndex = 0;

  Map<IconData,String> bottomNavBar = {
    Icons.home : 'Home',
    Icons.local_offer_sharp  : 'Package',
    Icons.person : 'Profile',
    Icons.apps_outlined : 'More',
  };

  List<Widget> pages = const [
    Homepage(),
    BuyPremiumProgram(),
    MyProfile(),
    More(),
  ];

  FavouriteViewModel? favouriteViewModel;

  @override
  void didChangeDependencies() {
    favouriteViewModel = Provider.of<FavouriteViewModel>(context,listen: false);
    super.didChangeDependencies();
  }

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      favouriteViewModel!.setUserId(context);
      if(favouriteViewModel!.uiStatus != UiStatus.success){
        favouriteViewModel!.fetchFavourites();
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    double height = Screen.screenHeight(context);
    double width = Screen.screenWidth(context);
    double scaleFactor = width/Screen.designWidth;
    return Scaffold(
      body: pages[currentIndex],
      bottomNavigationBar: Container(
        padding: EdgeInsetsGeometry.symmetric(vertical: height * 0.01),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(
                bottomNavBar.length, 
                (index) {
                  return Expanded(
                    child: GestureDetector(
                      onTap: (){
                        setState(() {
                          currentIndex = index;
                        });
                      },
                      child: Container(
                        color: Colors.transparent,
                        child: Column(
                          children: [
                            Icon(bottomNavBar.keys.elementAt(index),size: scaleFactor * 25,color: (currentIndex == index) ? AppColor.primaryColor : AppColor.boxText),
                            SizedBox(height: height * 0.005),
                            CustomText(text: bottomNavBar.values.elementAt(index), color: (currentIndex == index) ? AppColor.primaryColor : AppColor.textColor, fontSize: 14, fontWeight: FontWeight.w500),
                          ],
                        ),
                      ),
                    )
                  );
                },
              ) 
            ),
          ],
        ),
      ),
    );
  }
}