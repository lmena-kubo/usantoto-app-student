import 'package:flutter/material.dart';
import 'package:santoto/config/config.dart';
import 'package:santoto/core/core.dart';
import 'package:santoto/features/feature_stereo/domain/domain.dart';

class ItemPodcast extends StatelessWidget {
  final Function(Podcast podcast) onSelect;
  final Podcast podcast;
  const ItemPodcast({super.key, required this.onSelect, 
    required this.podcast});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ()=>onSelect(podcast),
      child: Container(
        color: Colors.transparent,
        margin: EdgeInsets.only(right: 16),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network("",width: 135,height: 135,fit: BoxFit.cover,
              errorBuilder: (_,__,___)=>PlaceHolderImage(width: 135,height: 135)),
            ),
            const SizedBox(height: 8),
            Text(
              "Hablando de la U",
              style: TextStyles.poppins(size: 14,color: AppColors.bluePrimary,
                  fontWeight: AppFonts.medium),
            ),
            Text(
              "07/04/2025",
              style: TextStyles.poppins(size: 14,color: AppColors.bluePrimary,
                  fontWeight: AppFonts.semiBold),
            )
          ],
        ),
      ),
    );
  }
}
