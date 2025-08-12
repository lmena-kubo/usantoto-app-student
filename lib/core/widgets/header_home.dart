import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ionicons/ionicons.dart';
import 'package:santoto/config/config.dart';
import 'package:santoto/features/feature_home/feature_home.dart';

class HeaderHome extends StatelessWidget {
  final String title;
  final String subTitle;
  final Color? bellColor;
  const HeaderHome({super.key, required this.title, required this.subTitle, this.bellColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 140,
      padding: EdgeInsets.only(bottom: 5),
      child: Stack(
        children: [
          SvgPicture.asset("assets/svg/header_home.svg",
              width: double.infinity,
              fit: BoxFit.fill),
          Container(
            alignment: Alignment.centerLeft,
            margin: EdgeInsets.only(left: 32,right: 20),
            child: ShapeDataUser(title: title,subTitle: subTitle,),
          ),
          Positioned(
            bottom: 20,
            right: 32,
            child: Stack(
              children: [
                Icon(
                  Ionicons.notifications,
                  size: 30,
                  color: bellColor ?? AppColors.blueThird,
                ),
                Positioned(
                  top: 0,
                  right: 0,
                  child: Container(
                    padding: EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.red
                    ),
                    child: Center(
                      child: Text(
                        "1",
                        style: TextStyles.poppins(size: 10,color: Colors.white),
                      ),
                    ),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
