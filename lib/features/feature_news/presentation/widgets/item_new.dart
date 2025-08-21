import 'package:flutter/material.dart';
import 'package:santoto/config/config.dart';
import 'package:santoto/features/feature_news/domain/entities/entities.dart';

import '../../../../core/core.dart';

class ItemNew extends StatelessWidget {
  final New notice;
  final Function(New notice) onSelect;
  const ItemNew({super.key, required this.notice, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ()=>onSelect(notice),
      child: Container(
        width: 152,
        height: 180,
        padding: EdgeInsets.only(left: 7,right: 7,top: 8,bottom: 17),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Colors.white,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(notice.image,width: double.infinity,height: 80,fit: BoxFit.cover,
                  errorBuilder: (_,__,___)=>PlaceHolderImage(width: double.infinity, height: 80)
              ),
            ),
            const SizedBox(height: 16),
            Text(
              Utils().upperFirstCase(notice.programs.first.name),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyles.poppins(size: 12,color: AppColors.blueThird,
              fontWeight: AppFonts.semiBold),
            ),
            const SizedBox(height: 2),
            Text(
              Utils().upperFirstCase(notice.text),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyles.poppins(size: 12,color: AppColors.bluePrimary,
                  fontWeight: AppFonts.semiBold),
            ),
          ],
        ),

      ),
    );
  }
}
