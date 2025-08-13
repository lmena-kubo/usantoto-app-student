import 'package:flutter/material.dart';
import 'package:santoto/config/config.dart';
import 'package:santoto/core/core.dart';
import 'package:santoto/features/feature_events/domain/domain.dart';

class ItemEvent extends StatelessWidget {
  final Function(Event event) onSelect;
  final Event event;
  const ItemEvent({super.key, required this.onSelect, required this.event});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ()=>onSelect(event),
      child: Container(
        width: double.infinity,
        margin: EdgeInsets.only(bottom: 22),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10)
        ),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 8,right: 8,top: 8,bottom: 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network(event.image,width: double.infinity,height: 191,fit: BoxFit.cover,
                      errorBuilder: (_,__,___){
                      return PlaceHolderImage(height:191,width: double.infinity,);
                    },),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    Utils().upperFirstCase(event.name),
                    style: TextStyles.poppins(size: 16,color: AppColors.bluePrimary,
                        fontWeight: AppFonts.semiBold),
                  ),
                  Text(
                    Utils().upperFirstCase(event.organizer),
                    style: TextStyles.poppins(size: 16,color: AppColors.bluePrimary),
                  ),
                ],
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
      ),
    );
  }
}
