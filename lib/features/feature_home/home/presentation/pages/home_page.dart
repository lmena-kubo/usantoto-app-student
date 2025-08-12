import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:santoto/config/config.dart';
import 'package:santoto/features/feature_home/feature_home.dart';



class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  late HomeProvider homeProvider;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGround,
      body: SafeArea(child: _body()),
    );
  }

  Widget _body(){
    return Stack(
      children: [
        Column(
          children: [
            Expanded(child: SingleChildScrollView(
              child: Column(
                children: [
                  HeaderHome(title: "${"hello".tr()},",subTitle: "Juan Felipe",),
                  const SizedBox(height: 24),
                  HomeOptions(),
                  const SizedBox(height: 24),
                  MyNotesSection(),
                  InfoSection(),
                  EventsSection(),
                  const SizedBox(height: 50),
                ],
              ),
            ))
          ],
        )
      ],
    );
  }


}
