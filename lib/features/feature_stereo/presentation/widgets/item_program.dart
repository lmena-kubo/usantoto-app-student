import 'package:flutter/material.dart';
import 'package:santoto/features/feature_stereo/domain/domain.dart';

import '../../../../config/config.dart';
import '../../../../core/core.dart';

class ItemProgram extends StatelessWidget {
  final Function(SourceStereo program) onSelect;
  final SourceStereo program;
  final double marginRight;
  const ItemProgram({super.key, required this.onSelect, required this.program,  this.marginRight = 8});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ()=>onSelect(program),
      child: Container(
        color: Colors.transparent,
        width: 140,
        margin: EdgeInsets.only(right: marginRight),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(program.image,width: 140,height: 135,fit: BoxFit.cover,
                  errorBuilder: (_,__,___)=>PlaceHolderImage(width: 140,height: 135)),
            ),
            const SizedBox(height: 8),
            Text(
              program.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyles.poppins(size: 14,color: AppColors.blueSecondary,
                  fontWeight: AppFonts.medium),
            ),
            Text(
              Utils().dateFormatPattern(program.createdAt, "dd/MM/yyyy"),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyles.poppins(size: 14,color: AppColors.blueSecondary,
                  fontWeight: AppFonts.semiBold),
            )

          ],
        ),
      ),
    );
  }
}
