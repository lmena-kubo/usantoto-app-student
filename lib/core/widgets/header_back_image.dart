import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

import '../../config/config.dart';
import '../core.dart';

class HeaderBackImage extends StatelessWidget {
  final String image;
  final double heightImage;
  final String title;
  final String subTitle;
  final Function? back;
  final bool fromImageNetwork;
  const HeaderBackImage({super.key, required this.image,
    this.heightImage = 200, required this.title, required this.subTitle, this.back, this.fromImageNetwork = false});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
            color: Colors.transparent,
            child:fromImageNetwork ? Image.network(image,width: double.infinity,height: 368,fit: BoxFit.cover,) :
            Image.asset("assets/png/$image",width: double.infinity,height: 368)),

        Container(
          width: double.infinity,
          height: 150,
          padding: EdgeInsets.only(bottom: 5),
          child: Stack(
            children: [
              SvgPicture.asset("assets/svg/header_home.svg",
                  width: double.infinity,
                  fit: BoxFit.fill),
              Container(
                  alignment: Alignment.centerLeft,
                  margin: EdgeInsets.only(left: 32,right: 20,top: 50),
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
        Positioned(
            bottom: 151,
            child: CurveBack(back: back??()=>context.pop())),
      ],
    );
  }
}


