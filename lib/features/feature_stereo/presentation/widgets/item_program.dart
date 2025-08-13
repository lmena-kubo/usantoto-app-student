import 'package:flutter/material.dart';
import 'package:santoto/features/feature_stereo/domain/domain.dart';

import '../../../../config/config.dart';
import '../../../../core/core.dart';

class ItemProgram extends StatelessWidget {
  final Function(Program program) onSelect;
  final Program program;
  const ItemProgram({super.key, required this.onSelect, required this.program});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ()=>onSelect(program),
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
