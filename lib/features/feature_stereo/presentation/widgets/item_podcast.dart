import 'package:flutter/material.dart';
import 'package:santoto/config/config.dart';
import 'package:santoto/core/core.dart';
import 'package:santoto/features/feature_stereo/domain/domain.dart';

class ItemPodcast extends StatelessWidget {
  final Function(SourceStereo podcast) onSelect;
  final SourceStereo podcast;
  final double marginRight;
  const ItemPodcast({super.key, required this.onSelect, 
    required this.podcast, this.marginRight = 8});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ()=>onSelect(podcast),
      child: Container(
        width: 140,
        margin: EdgeInsets.only(right: marginRight),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(podcast.image,width: 140,height: 135,fit: BoxFit.cover,
              errorBuilder: (_,__,___)=>PlaceHolderImage(width: 140,height: 135)),
            ),
            const SizedBox(height: 8),
            Text(
              podcast.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyles.poppins(size: 14,color: AppColors.bluePrimary,
                  fontWeight: AppFonts.medium),
            ),
            Text(
              Utils().dateFormatPattern(podcast.createdAt, "dd/MM/yyyy"),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyles.poppins(size: 14,color: AppColors.bluePrimary,
                  fontWeight: AppFonts.semiBold),
            )
          ],
        ),
      ),
    );
  }
}
