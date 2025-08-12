import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:santoto/config/config.dart';
import 'package:santoto/features/feature_home/main/main.dart';

class MainBottomBar extends StatelessWidget {
  MainBottomBar({super.key});

  List<Map<String,dynamic>> items = [
    {"image":"ic_calendar.svg","title":"schedule".tr()},
    {"image":"ic_sac.svg","title":"sac".tr()},
    {"image":"ic_target.svg","title":"target".tr()},
    {"image":"ic_hour.svg","title":"hour".tr()}
  ];

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<MainProvider>(context);
    return Container(
      width: double.infinity,
      color: AppColors.backGround,
      child: AnimatedBottomNavigationBar.builder(
        itemCount: items.length,
        tabBuilder: (int index, bool isActive) {
          return ItemBottom(image: items[index]["image"], title: items[index]["title"],isSelect:provider.homeSelected ? false : isActive ,);
        },
        backgroundColor: AppColors.bluePrimary,
        activeIndex: provider.index,
        splashColor: AppColors.yellow,
       // notchAndCornersAnimation: borderRadiusAnimation,
        splashSpeedInMilliseconds: 300,
        notchSmoothness: NotchSmoothness.defaultEdge,
        gapLocation: GapLocation.center,
        leftCornerRadius: 0,
        rightCornerRadius: 0,
        onTap: (index) {
          provider.homeSelected = false;
          provider.index = index;
        }
        //hideAnimationController: hideBottomBarAnimationController,
      ),
    );
  }
}
