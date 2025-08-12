import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../config/config.dart';

class CustomRoundButtonAdd extends StatelessWidget {
  final String image;
  final Color? bgColor;
  final String? title;
  final double? padding;
  final double withImage;
  final double heightImage;
  final Function add;
  const CustomRoundButtonAdd({super.key,required this.image, this.bgColor, this.title,
    this.padding, this.withImage = 22.26, this.heightImage = 24.31, required this.add});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ()=>add(),
      child: Stack(
        children: [
          Column(
            children: [
              Container(
                padding: EdgeInsets.all(padding ?? 13),
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: bgColor ?? AppColors.bluePrimary
                ),
                child: Center(
                  child: SvgPicture.asset("assets/svg/$image",width: withImage,height: heightImage),
                ),
              ),
              title != null ? SizedBox(width:64,
                  child: Text(
                    title!,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    style: TextStyles.poppins(size: 12,color: AppColors.gray.withValues(alpha: .5)),
                  )): Container()
            ],
          ),
          Positioned(
            bottom: 0,
            right: 0,
            child:SvgPicture.asset("assets/svg/ic_add.svg",width: 23,height: 23),
          )
        ],
      ),
    );
  }
}
