import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:santoto/config/config.dart';
import 'package:santoto/core/core.dart';
import 'package:santoto/features/feature_events/presentation/pages/events_page.dart';
import 'package:santoto/features/feature_home/feature_home.dart';
import 'package:santoto/features/feature_onboarding/feature_onboarding.dart';

import '../../../../../core/auth/auth_provider.dart';
import '../../../../../dependency_injection.dart';

class MainPage extends StatefulWidget {
  static const String routeName = 'main';
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> with TickerProviderStateMixin  {

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_){
    //  _validateExpireToken();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MainProvider>();
    return Scaffold(
      body: IndexedStack(
        index: _index(homeSelected: provider.homeSelected, indexNav: provider.index),
        children: [
          EventsPage(),
          Container(
            width: double.infinity,
            height: MediaQuery.of(context).size.height,
            color: AppColors.yellow,
            child: Center(
              child: Text("SAC",
                  style: TextStyles.poppins(size: 24,color: Colors.white,fontWeight: AppFonts.semiBold)),
            ),
          ),
          HomePage(),
          Container(
            width: double.infinity,
            height: MediaQuery.of(context).size.height,
            color: AppColors.green,
            child: Center(
              child: Text("Carnet",
                  style: TextStyles.poppins(size: 24,color: Colors.white,fontWeight: AppFonts.semiBold)),
            ),
          ),
          Container(
            width: double.infinity,
            height: MediaQuery.of(context).size.height,
            color: AppColors.blueSecondary,
            child: Center(
              child: Text("Horario",
              style: TextStyles.poppins(size: 24,color: Colors.white,fontWeight: AppFonts.semiBold),),
            ),
          )
        ],
      ),
      floatingActionButton: MediaQuery.of(context).viewInsets.bottom == 0 ? FloatingActionButton(
        backgroundColor: AppColors.blueThird,
        shape: const CircleBorder(),
        child:ItemBottom(image: "ic_home.svg".tr(), title: "home".tr(),isSelect: false,),
        onPressed: (){
          provider.homeSelected = true;
        },
      ):Container(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: MainBottomBar(),
    );
  }

  int _index({required bool homeSelected,required indexNav}){
    if(homeSelected){
      return 2;
    }else{
      if(indexNav >=2) return indexNav +=1;
      return indexNav;
    }
  }

  _validateExpireToken()async {
    String authToken = await SecureStorage().readAuthToken();
    if(authToken == ""){
      if(mounted)context.goNamed(LoginPage.routeName);
    }
  }
}
