import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:santoto/core/core.dart';

import '../../config/config.dart';

class EmptyWidget extends StatelessWidget {
  final String image;
  final String description;
  final String titleButton;
  final double widthImage;
  final double heightImage;
  final bool showButton;
  final Function? actionButton;
  const EmptyWidget({super.key, required this.image, required this.description, this.titleButton = "",
    this.widthImage = 45, this.heightImage = 45, this.showButton = false, this.actionButton});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset("assets/svg/$image",width: widthImage,height: heightImage),
          const SizedBox(height: 17),
          Text(
            description,
            textAlign: TextAlign.center,
            style: TextStyles.poppins(size: 15,color: AppColors.bluePrimary),
          ),
          Visibility(
            visible: showButton,
            child: Column(
              children: [
                const SizedBox(height: 17),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 45),
                  child: CustomButton(action: ()=>actionButton != null ? actionButton!() : {},
                      title: titleButton,bgColor: AppColors.blueSecondary,borderRadius: 20,textColor: Colors.white,)
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
