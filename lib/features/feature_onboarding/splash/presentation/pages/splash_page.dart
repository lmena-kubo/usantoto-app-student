import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:santoto/config/config.dart';
import 'package:santoto/core/core.dart';
import 'package:santoto/features/feature_home/main/main.dart';
import 'package:santoto/features/feature_onboarding/feature_onboarding.dart';

class SplashPage extends StatefulWidget {
  static const String routeName = 'splash';
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {

  final _secureStorage = SecureStorage();
  final _prefs = SharePreference();

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_){
      Future.delayed(const Duration(seconds: 3)).then((_){_validateNavigate();});
    });
    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bluePrimary,
      body: _body(),
    );
  }

  _body(){
    return Center(
      child:FadeIn(child: SvgPicture.asset("assets/svg/logo.svg",width: 120,height: 120)),
    );
  }


  _navigate({required String authToken}){
    if(authToken != ""){
      context.goNamed(MainPage.routeName);
    }else{
      if(_prefs.showTour ){
        context.goNamed(TourPage.routeName);
      }else{
        context.goNamed(LoginPage.routeName);
      }
    }
  }

  _validateNavigate() async {
    String authToken = await _secureStorage.readAuthToken();
    _navigate(authToken: authToken);
  }
}
