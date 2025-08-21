import 'package:flutter/material.dart';
import 'package:santoto/config/config.dart';
import 'package:santoto/core/core.dart';
import 'package:santoto/features/feature_events/domain/domain.dart';


class ItemEvent extends StatelessWidget {
  final Event event;
  const ItemEvent({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 8),
      width: double.infinity,
      child: Row(
        children: [
          Container(
            height: 50,
            padding: EdgeInsets.symmetric(horizontal: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(topLeft: Radius.circular(20),bottomLeft:  Radius.circular(20)),
              color: AppColors.green
            ),
            child: Center(
              child: Text(
                Utils().dateFormatPattern(event.eventDateInit, "dd MMM"),
                style: TextStyles.poppins(size: 12,color: Colors.white,fontWeight: AppFonts.medium),
              ),
            ),
          ),
          Container(
            height: 50,
            padding: EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.only(topRight: Radius.circular(20),bottomRight:  Radius.circular(20)),
                color: Colors.white
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  event.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyles.poppins(size: 12,color: AppColors.gray,fontWeight: AppFonts.semiBold),
                ),
                Text(
                  event.description,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyles.poppins(size: 12,color: AppColors.gray,),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
