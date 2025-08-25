import 'package:flutter/material.dart';
import 'package:santoto/features/feature_events/domain/entities/entities.dart';

import '../../../../config/config.dart';
import '../../../../core/core.dart';

class ItemPrincipalEvent extends StatelessWidget {
  final Event event;
  final Function(Event event) onSelect;
  const ItemPrincipalEvent({super.key, required this.event, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ()=>onSelect(event),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.only(bottom: 15),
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
                    child: Image.network(event.image,width: double.infinity,height: 191,fit: BoxFit.cover,
                        errorBuilder: (_,__,___)=>PlaceHolderImage(width: double.infinity, height: 191)),
                  ),
                ),
                Positioned(
                  top: 0,
                  right: 0,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 16,vertical: 8),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: AppColors.green
                    ),
                    child: Center(
                      child: Text(
                        Utils().describeDate(DateTime.parse(event.eventDateInit)),
                        style: TextStyles.poppins(size: 14,color: Colors.white,fontWeight: AppFonts.semiBold),
                      ),
                    ),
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
                    Utils().upperFirstCase(event.name),
                    style: TextStyles.poppins(size: 16,color: AppColors.bluePrimary,
                        fontWeight: AppFonts.semiBold),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    Utils().upperFirstCase(event.description),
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
