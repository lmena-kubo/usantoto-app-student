import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ionicons/ionicons.dart';
import 'package:santoto/config/config.dart';

class ShapeDataUser extends StatelessWidget {
  final String title;
  final String subTitle;
  const ShapeDataUser({super.key, required this.title, required this.subTitle});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          width: 79,height: 51,
          child: Stack(
            children: [
              SvgPicture.asset("assets/svg/bg_image.svg"),
              Padding(
                padding: const EdgeInsets.only(left: 6),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle
                    ),
                    child: Image.asset("assets/png/ic_avatar.png",width: 40,height: 40,),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 15),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Icon(
                    Ionicons.chevron_forward_circle_outline,
                    size: 12,
                    color: Colors.white,
                  ),
                ),
              )
            ],
          ),
        ),
        const SizedBox(width: 3),
        SizedBox(
          width: 150,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyles.poppins(size: 22,color: AppColors.yellow,fontWeight: AppFonts.semiBold),
              ),
              Text(
                subTitle,
                style: TextStyles.poppins(size: 20,color: Colors.white,fontWeight: AppFonts.semiBold),
              ),
            ],
          ),
        )
      ],
    );
  }
}
