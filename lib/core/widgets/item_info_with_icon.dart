import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../config/config.dart';


class ItemInfoWithIcon extends StatelessWidget {
  final String image;
  final String title;
  final String value;
  final Color? valueColor;
  final Function? actionValue;
  final double withImage;
  final double heightImage;
  const ItemInfoWithIcon({super.key, required this.image,
    required this.title, required this.value, this.valueColor, this.actionValue,
    this.withImage =13, this.heightImage = 13});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 2),
          child: SvgPicture.asset("assets/svg/$image",width:withImage,height: heightImage),
        ),
        const SizedBox(width: 8),
        Expanded(
          child:Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyles.poppins(size: 15,fontWeight: AppFonts.semiBold,
                    color: AppColors.bluePrimary),
              ),
              const SizedBox(height: 8),
              GestureDetector(
                onTap: actionValue != null ? ()=>actionValue!() : (){},
                child: Text(
                  value,
                  style: TextStyles.poppins(size: 14,color: valueColor ?? AppColors.bluePrimary,),
                ),
              )
            ],
          ) ,
        ),

        const SizedBox(height: 8),
      ],
    );
  }
}
