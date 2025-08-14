import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:santoto/config/config.dart';
import 'package:santoto/core/core.dart';

class HeaderSimpleBack extends StatelessWidget {
  final String title;
  final String subTitle;
  final String nameModule;
  final Function? back;
  const HeaderSimpleBack({super.key, required this.title, required this.subTitle, required this.nameModule, this.back});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          padding: EdgeInsets.only(right: 32,top: 135,bottom: 23),
          decoration: BoxDecoration(
              color: AppColors.bluePrimary,
              borderRadius: BorderRadius.only(bottomRight: Radius.circular(32),
                  bottomLeft: Radius.circular(32))
          ),
          child: Stack(
            children: [
              CurveBack(back: back??()=>context.pop()),
              Center(
                child: Container(
                  width: double.infinity,
                  margin: EdgeInsets.only(left:32,top: 20),
                  padding: EdgeInsets.symmetric(horizontal: 30),
                  child: Text(
                    nameModule,
                    textAlign: TextAlign.center,
                    style: TextStyles.poppins(size: 20,color: Colors.white,fontWeight: AppFonts.semiBold),
                  ),
                ),
              ),
            ],
          ),
        ),
        Container(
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
                margin: EdgeInsets.only(left: 32,right: 20,top: 30),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      style: TextStyles.poppins(size: 24,color: AppColors.yellow,fontWeight: AppFonts.semiBold),
                    ),
                    Text(
                      subTitle,
                      maxLines: 1,
                      style: TextStyles.poppins(size: 20,color: Colors.white,fontWeight: AppFonts.semiBold),
                    )
                  ],
                )
              ),
            ],
          ),
        ),
      ],
    );
  }
}
