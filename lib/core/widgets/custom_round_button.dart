import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:santoto/config/config.dart';

class CustomRoundButton extends StatelessWidget {
  final String image;
  final Color? bgColor;
  final Function action;
  final String? title;
  final double? padding;
  final double withImage;
  final double heightImage;
  const CustomRoundButton({super.key, required this.image, this.bgColor, required this.action, this.title,
    this.padding, this.withImage = 22.26, this.heightImage = 24.31});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ()=>action(),
      child: Container(
        margin: EdgeInsets.only(right: 10),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(padding ?? 15),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: bgColor ?? AppColors.blueFour
              ),
              child: Center(
                child: SvgPicture.asset("assets/svg/$image",width: withImage,height: heightImage),
              ),
            ),
            title != null ? SizedBox(width:70,
                child: Text(
                  title!,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  style: TextStyles.poppins(size: 12,color: AppColors.bluePrimary.withValues(alpha: .8)),
                )): Container()
          ],
        ),
      ),
    );
  }
}
