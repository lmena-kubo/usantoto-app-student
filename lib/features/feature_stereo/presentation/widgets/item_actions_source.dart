import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ionicons/ionicons.dart';
import 'package:santoto/config/config.dart';
import 'package:santoto/core/core.dart';
import 'package:santoto/features/feature_stereo/domain/domain.dart';

class ItemActionsSource extends StatelessWidget {
  final SourceStereo? sourceStereo;
  const ItemActionsSource({super.key, required this.sourceStereo});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: 32),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  Utils().upperFirstCase(sourceStereo?.name??""),
                  style: TextStyles.poppins(size: 16,color: AppColors.blueSecondary,
                  fontWeight: AppFonts.medium),
                ),
                Text(
                  "stereo_santoto",
                  style: TextStyles.poppins(size: 14,color: AppColors.gray2,
                  fontWeight: AppFonts.semiBold),
                ).tr(),
                const SizedBox(height: 8),
                Text(
                 "Lista . 58:13:13 60 pistas ${Utils().dateFormatPattern(sourceStereo?.recordDate??"", "dd MMMM yyyy")}",
                  style: TextStyles.poppins(size: 12,color: AppColors.gray2),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Icon(
                      Ionicons.heart_outline,
                      size: 25,
                      color: AppColors.gray2,
                    ),
                    const SizedBox(width: 15),
                    Icon(
                      Ionicons.repeat_outline,
                      size: 25,
                      color: AppColors.gray2,
                    ),
                    const SizedBox(width: 15),
                    Icon(
                      Ionicons.push_outline,
                      size: 25,
                      color: AppColors.gray2,
                    )
                  ],
                )
              ],
            ),
          ),
          const SizedBox(width: 9),
          Container(
            width: 39,
            height: 39,
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.blueThird
            ),
            child: SvgPicture.asset("assets/svg/ic_alter.svg"),
          )
        ],
      ),
    );
  }
}
