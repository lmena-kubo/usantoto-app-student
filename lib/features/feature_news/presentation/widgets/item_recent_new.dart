import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:santoto/config/config.dart';
import 'package:santoto/config/theme/app_colors.dart';
import 'package:santoto/core/core.dart';
import 'package:santoto/features/feature_news/domain/entities/new.dart';

class ItemRecentNew extends StatelessWidget {
  final New newRecent;
  final Function(New newRecent) onSelect;
  const ItemRecentNew({super.key, required this.newRecent, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ()=>onSelect(newRecent),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.only(right: 9,bottom: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        child:Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Padding(
                  padding: EdgeInsets.only(left: 16),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.network(newRecent.image,width: double.infinity,height: 191,fit: BoxFit.cover,
                    errorBuilder: (_,__,___)=>PlaceHolderImage(width: double.infinity, height: 191)),
                  ),
                ),
                Positioned(
                  top: 0,
                  left: 0,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 13,vertical: 7),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: AppColors.green,
                    ),
                    child: Text(
                      "last_new",
                      style: TextStyles.poppins(size: 12,color: Colors.white,fontWeight: AppFonts.semiBold),
                    ).tr(),
                  ),
                )
              ],
            ),
            const SizedBox(height: 16),
            Padding(
              padding: EdgeInsets.only(left: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    Utils().upperFirstCase(newRecent.programs.first.name),
                    style: TextStyles.poppins(size: 12,color: AppColors.blueThird,fontWeight: AppFonts.semiBold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    Utils().upperFirstCase(newRecent.subject),
                    style: TextStyles.poppins(size: 16,color: AppColors.bluePrimary,
                        fontWeight: AppFonts.semiBold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    Utils().upperFirstCase(newRecent.text),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyles.poppins(size: 16,color: AppColors.bluePrimary,
                        fontWeight: AppFonts.medium),
                  ),
                ],
              ),
            )

          ],
        ),
      ),
    );
  }
}
