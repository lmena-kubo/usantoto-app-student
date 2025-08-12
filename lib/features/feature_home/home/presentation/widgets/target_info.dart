import 'package:flutter/material.dart';
import 'package:santoto/config/config.dart';

class TargetInfo extends StatelessWidget {
  final String url;
  final String desc;
  const TargetInfo({super.key, required this.url, required this.desc});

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
            child: Image.network(url,width: 173,height: 74,fit: BoxFit.cover,
            errorBuilder: (_,__,___)=>Container(width: 173,height: 74,color: AppColors.gray.withValues(alpha: .1),),),
          ),
          const SizedBox(height: 7),
          Text(
            desc,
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
