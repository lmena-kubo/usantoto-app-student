import 'package:flutter/material.dart';
import 'package:santoto/config/config.dart';
import 'package:santoto/core/core.dart';

import '../../../../feature_news/domain/domain.dart';

class TargetInfo extends StatelessWidget {
  final New notice;
  const TargetInfo({super.key, required this.notice});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 189,
      height: 158,
      margin: EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.white
      ),
      padding: EdgeInsets.symmetric(horizontal: 8,vertical: 8),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(notice.image,width: 173,height: 74,fit: BoxFit.cover,
            errorBuilder: (_,__,___)=>PlaceHolderImage(width: 172, height: 74),),
          ),
          const SizedBox(height: 7),
          Text(
            notice.text,
            maxLines: 4,
            overflow: TextOverflow.ellipsis,
            style: TextStyles.poppins(size: 12,color: AppColors.blueSecondary,
                fontWeight: AppFonts.medium),
          )
        ],
      ),
    );
  }


}
