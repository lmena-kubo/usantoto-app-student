import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ionicons/ionicons.dart';
import 'package:provider/provider.dart';
import 'package:santoto/config/config.dart';
import 'package:santoto/core/core.dart';
import 'package:santoto/features/feature_home/feature_home.dart';
import 'package:santoto/features/feature_onboarding/feature_onboarding.dart';
import 'package:santoto/features/feature_onboarding/login/presentation/widgets/header.dart';

import '../../../../../dependency_injection.dart';
import '../providers/login_provider.dart';

class LoginPage extends StatefulWidget {
  static const String routeName = 'login';
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  late LoginProvider loginProvider;

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_){
      locator.get<AuthProvider>().changeState(AuthStates.outLogged);
      loginProvider.generateAccessTokenService(
          showError: (error)=>Utils().showSnackBar(context, message: error,fromError: true),
          after: (){
            loginProvider.getRolesService(
              showError: (error)=>Utils().showSnackBar(context, message: error,fromError: true),
            );
          }
      );
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    loginProvider = Provider.of<LoginProvider>(context);
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(top: false,child: _body(),),
    );
  }

  Widget _body(){
    return Stack(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
           Expanded(child: SingleChildScrollView(
             child: Column(
               crossAxisAlignment: CrossAxisAlignment.start,
               children: [
                 Header(),
                 const SizedBox(height: 25),
                 Padding(
                   padding: EdgeInsets.symmetric(horizontal: 25),
                   child: Column(
                     crossAxisAlignment: CrossAxisAlignment.start,
                     children: [
                       Text(
                         "welcome",
                         style: TextStyles.poppins(size: 35,fontWeight: AppFonts.semiBold,color: AppColors.bluePrimary),
                       ).tr(),
                       Text(
                         "tomasino",
                         style: TextStyles.poppins(size:35,fontWeight: AppFonts.semiBold,color: Colors.black),
                       ).tr(),
                       const SizedBox(height: 25),
                       CustomDropDown(
                           items: loginProvider.roles,
                           applyTranslate: true,
                           onSelect: (value)=>loginProvider.typeProfileValue = value,
                           hintText: "profile_type".tr(),
                           icon: Icon(Ionicons.person,color: AppColors.blueThird,size: 20),
                           value: loginProvider.typeProfileValue),
                       const SizedBox(height: 10),
                       CustomTextField(
                           hintText: "email".tr(),
                           controller: _emailController,
                           prefixIcon: Icon(
                             Ionicons.mail,
                             size: 20,
                             color: AppColors.blueThird,
                           ),
                          textInputType: TextInputType.emailAddress
                       ),
                       const SizedBox(height: 10),
                       CustomTextField(
                           hintText: "password".tr(),
                           showPassword: (value)=>loginProvider.obscureTextPassword = value,
                           fromPassword: true,
                           obscureText: loginProvider.obscureTextPassword,
                           controller: _passwordController,
                           prefixIcon: Icon(
                             Ionicons.lock_closed,
                             size: 20,
                             color: AppColors.blueThird,
                           ),
                           textInputType: TextInputType.emailAddress
                       ),
                       const SizedBox(height: 30),
                       CustomButton(action: _login, title: "enter".tr()),
                       const SizedBox(height: 15),
                       Center(
                         child: GestureDetector(
                           onTap: _recoverPassword,
                           child: Container(
                             padding: EdgeInsets.all(5),
                             color: Colors.transparent,
                             child: Text(
                               "forgot_password",
                               style: TextStyles.poppins(size: 14,color: AppColors.gray,
                               decorationColor: AppColors.gray,decoration: TextDecoration.underline),
                             ).tr(),
                           ),
                         ),
                       ),
                       const SizedBox(height: 20),
                     ],
                   ),
                 )
               ],
             ),
           ))
          ],
        ),
        Visibility(
          visible: loginProvider.isLoading,
          child: LoadingProgress(),
        )
      ],
    );
  }

  _recoverPassword(){}

  _login(){
    ParamsLogin params = ParamsLogin(
        email: _emailController.text,
        password: _passwordController.text,
        platform: "app",
        userRole: loginProvider.typeProfileValue??""
    );
    Map<String,dynamic> validateFields = loginProvider.validateFields(params);
    if(validateFields["success"]){
      loginProvider.loginService(
          showError: (error)=> Utils().showSnackBar(context, message:error,fromError: true),
          after: (message){
            locator.get<AuthProvider>().changeState(AuthStates.logged);

           // Utils().goToPushAndRemoveUntil(context, MainPage());
            context.goNamed(MainPage.routeName);
          },
          params: params);
    }else{
      Utils().showSnackBar(context, message: validateFields["message"],fromError: true);
    }

  }
}
