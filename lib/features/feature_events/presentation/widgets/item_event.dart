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
        width: 152,
        height: 180,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Colors.white,
        ),
        child:  Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Padding(
                  padding: EdgeInsets.only(left: 7,right: 7,top: 8,bottom: 15),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network(event.image,width: double.infinity,height: 80,fit: BoxFit.cover,
                      errorBuilder: (_,__,___){
                        return PlaceHolderImage(width: double.infinity,height: 80,);
                      },),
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
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 7),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    Utils().upperFirstCase(event.name),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyles.poppins(size: 16,color: AppColors.bluePrimary,
                        fontWeight: AppFonts.semiBold),
                  ),
                  Text(
                   Utils().upperFirstCase(event.organizer),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyles.poppins(size: 16,color: AppColors.bluePrimary),
                  ),
                ],
              ),
            ),

          ],
        ),
      ),
    );
  }
}
