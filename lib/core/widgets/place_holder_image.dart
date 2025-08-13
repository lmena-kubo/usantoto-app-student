import 'package:flutter/material.dart';
import 'package:ionicons/ionicons.dart';

import '../../config/config.dart';

class PlaceHolderImage extends StatelessWidget {
  final double width;
  final double height;
  const PlaceHolderImage({super.key, required this.width, required this.height});

  @override
  Widget build(BuildContext context) {
    return  Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.bluePrimary.withValues(alpha: .2),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(
        child: Icon(
            Ionicons.image_outline,
            size: 30,
            color:  AppColors.gray.withValues(alpha: .9)
        ),
      ),
    );
  }
}
