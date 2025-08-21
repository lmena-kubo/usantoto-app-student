import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:santoto/config/config.dart';
import 'package:santoto/core/core.dart';
import 'package:santoto/features/feature_home/feature_home.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  late HomeProvider homeProvider;

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_){
      homeProvider.setUserData();
      homeProvider.getNewsService(
          showError: (error){},//=>Utils().showSnackBar(context, message: error,fromError: true),
          after: (){
            homeProvider.getEventsService(
              showError: (error){}//=>Utils().showSnackBar(context, message: error,fromError: true),
            );
          });
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    homeProvider = Provider.of<HomeProvider>(context);
    return Scaffold(
      backgroundColor: AppColors.backGround,
      body: SafeArea(top:false,child: _body()),
    );
  }

  Widget _body(){
    return Stack(
      children: [
        Column(
          children: [
            HeaderHome(title: "${"hello".tr()},",subTitle:homeProvider.userData?.fullname??"",),
            Expanded(child: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 24),
                  HomeOptions(),
                  const SizedBox(height: 24),
                  MyNotesSection(),
                  InfoSection(news: homeProvider.news,),
                  Visibility(
                      visible: homeProvider.events.isNotEmpty,
                      child: EventsSection(events: homeProvider.events,)),
                  const SizedBox(height: 50),
                ],
              ),
            ))
          ],
        ),
        Visibility(
          visible: homeProvider.isLoading,
          child: LoadingProgress(),
        )
      ],
    );
  }


}
