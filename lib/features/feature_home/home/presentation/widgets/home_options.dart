import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:santoto/config/config.dart';
import 'package:santoto/features/feature_directory/presentation/pages/pages.dart';

import '../../../../../core/core.dart';

class HomeOptions extends StatelessWidget {
  const HomeOptions({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(left: 28),
      height: 90,
      child: ListView(
        itemExtent: 330/ 4,
        scrollDirection: Axis.horizontal,
        children: [
          CustomRoundButton(image: "ic_schedule.svg", action: ()=>_goToSchedule(context),
            title: "directory".tr(),),
          CustomRoundButton(image: "ic_library.svg", action: ()=>_goToCray(context),
            title:"cray".tr()),
          CustomRoundButton(image: "ic_cube.svg", action: ()=>_goToVirtualTrack(context),
            title: "virtual_tracks".tr(),),
          CustomRoundButton(image: "ic_persons.svg", action: ()=>_goToMyCampus(context),
            title: "my_campus".tr(),)

        ],
      ),
    );
  }

  _goToSchedule(BuildContext context){
    context.pushNamed(DirectoryPage.routeName);
  }

  _goToCray(BuildContext context){}

  _goToVirtualTrack(BuildContext context){}

  _goToMyCampus(BuildContext context){}
}
