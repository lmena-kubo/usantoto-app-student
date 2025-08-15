import 'package:flutter/material.dart';
import 'package:ionicons/ionicons.dart';
import 'package:santoto/config/config.dart';
import 'package:santoto/core/core.dart';
import 'package:santoto/features/feature_stereo/domain/domain.dart';

class ItemSourcePlayList extends StatelessWidget {
  final SourceStereo sourceStereo;
  final Function(SourceStereo sourceStereo) onSelect;
  const ItemSourcePlayList({super.key, required this.sourceStereo, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ()=>onSelect(sourceStereo),
      child: Container(
        width: double.infinity,
        margin: EdgeInsets.only(bottom: 2),
        padding: EdgeInsets.symmetric(horizontal: 32,vertical: 16),
        color: AppColors.gray3,
        child: Row(
          children: [
            ClipRRect(
                borderRadius: BorderRadius.circular(5),
                child: Image.network(sourceStereo.image,width: 71,height: 71,fit: BoxFit.cover,)
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    Utils().upperFirstCase(sourceStereo.name),
                    style: TextStyles.poppins(size: 12,color: AppColors.blueSecondary,fontWeight: AppFonts.medium),
                  ),
                  Text(
                    Utils().dateFormatPattern(sourceStereo.recordDate, "dd MMMM yyyy"),
                    style: TextStyles.poppins(size: 12,color: AppColors.blueSecondary,fontWeight: AppFonts.medium),
                  ),
                  Row(
                    children: [
                      Icon(
                        Ionicons.play,
                        size: 15,
                        color: AppColors.bluePrimary,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        Utils().convertMinutesToDuration(sourceStereo.duration),
                        style: TextStyles.poppins(size: 12,color: AppColors.blueSecondary,fontWeight: AppFonts.medium),
                      )
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
