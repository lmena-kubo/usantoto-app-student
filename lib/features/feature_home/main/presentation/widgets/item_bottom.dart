import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../config/config.dart';

class ItemBottom extends StatelessWidget {
  final String image;
  final String title;
  final double width;
  final double height;
  final bool isSelect;
  const ItemBottom({super.key,
    required this.image, required this.title,
    this.width = 18, this.height = 21, required this.isSelect});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset("assets/svg/$image",width:width,height:height,color: isSelect ? AppColors.yellow : Colors.white,),
        Text(
          title,
          style: TextStyles.poppins(size: 12,fontWeight: AppFonts.medium,
              color: isSelect ? AppColors.yellow : Colors.white),
        )
      ],
    );
  }
}
