import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:santoto/config/config.dart';
import 'package:santoto/core/core.dart';
import 'package:santoto/features/feature_events/domain/domain.dart';
import 'package:santoto/features/feature_home/feature_home.dart';

class EventsSection extends StatelessWidget {
  final List<Event> events;
  const EventsSection({super.key, required this.events});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 32,vertical: 5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "upcoming_events",
            style: TextStyles.poppins(size: 14,color: AppColors.bluePrimary,fontWeight: AppFonts.semiBold),
          ).tr(),
          const SizedBox(height: 16),
          ListView.builder(
              itemCount: events.length,
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemBuilder: (context,index){
                return ItemEvent(event: events[index]);
              }),
          const SizedBox(height: 16),
          Center(
            child: SizedBox(
              width: 150,
              child: CustomButton(action: ()=>_seeMore(context), title: "see_more".tr(),paddingVertical: 5,),
            ),
          )
        ],
      ),
    );
  }
  
  _seeMore(BuildContext context){}
}
