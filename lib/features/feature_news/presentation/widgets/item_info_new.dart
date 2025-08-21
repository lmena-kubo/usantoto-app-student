import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:santoto/config/config.dart';
import 'package:santoto/core/utils/utils.dart';
import 'package:santoto/features/feature_news/domain/entities/entities.dart';

class ItemInfoNew extends StatelessWidget {
  final New? notice;
  const ItemInfoNew({super.key, required this.notice});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(top: 12,left: 20,right: 20,bottom: 11),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(topRight: Radius.circular(24),topLeft: Radius.circular(24)),
        color: AppColors.bluePrimary
      ),
      child: Column(
        children: [
          Text(
            "find_out_more",
            style: TextStyles.poppins(size: 16,color: Colors.white,fontWeight: AppFonts.semiBold),
          ).tr(),
          GestureDetector(
            onTap: ()=>Utils().goToPageWeb(notice?.url??"", context),
            child: Text(
              notice?.url??"",
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyles.poppins(
                  size: 16,color: AppColors.blueThird,
                  fontWeight: AppFonts.semiBold),
            ).tr(),
          )
        ],
      ),
    );
  }
}
