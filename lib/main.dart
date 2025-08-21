import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:santoto/features/feature_directory/presentation/presentation.dart';
import 'package:santoto/features/feature_events/presentation/presentation.dart';
import 'package:santoto/features/feature_home/feature_home.dart';
import 'package:santoto/features/feature_home/main/main.dart';
import 'package:santoto/features/feature_news/new.dart';
import 'package:santoto/features/feature_onboarding/feature_onboarding.dart';
import 'package:santoto/features/feature_stereo/presentation/presentation.dart';
import 'package:santoto/features/feature_stereo/presentation/providers/source_provider.dart';

import 'config/api/api.dart';
import 'config/routes_app/app_routes.dart';
import 'config/theme/app_colors.dart';
import 'config/theme/app_theme.dart';
import 'core/core.dart';
import 'dependency_injection.dart';
import 'features/feature_onboarding/login/presentation/providers/login_provider.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized();

  final prefs = SharePreference();
  await prefs.initPrefs();

  await EasyLocalization.ensureInitialized();
  await dependencyInjection();
  await Environment.initEnvironment();

  await EasyLocalization.ensureInitialized();

  runApp(EasyLocalization(
    supportedLocales: const[
      Locale('es', ''),
    ],
    path: 'assets/translations',
    fallbackLocale: const  Locale('es', ''),
    child: MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {

    SystemChrome.setSystemUIOverlayStyle(
        SystemUiOverlayStyle(
          statusBarColor: AppColors.bluePrimary,
          statusBarBrightness: Brightness.light,
          statusBarIconBrightness: Brightness.light,
        )
    );

    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown
    ]);

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => locator.get<LoginProvider>()),
        ChangeNotifierProvider(create: (_) => locator.get<HomeProvider>()),
        ChangeNotifierProvider(create: (_) => locator.get<AuthProvider>()),
        ChangeNotifierProvider(create: (_) => locator.get<TourProvider>()),
        ChangeNotifierProvider(create: (_) => locator.get<EventProvider>()),
        ChangeNotifierProvider(create: (_) => locator.get<StereoProvider>()),
        ChangeNotifierProvider(create: (_) => locator.get<SourceProvider>()),
        ChangeNotifierProvider(create: (_) => locator.get<DirectoryProvider>()),
        ChangeNotifierProvider(create: (_) => locator.get<NewsProvider>()),
        ChangeNotifierProvider(create: (_) => MainProvider()),
      ],
      child: MaterialApp.router(
        title: 'app.name'.tr(),
        theme: AppTheme.lightTheme,
        routerConfig: appRouter,
        debugShowCheckedModeBanner: false,
        localizationsDelegates: context.localizationDelegates,
        supportedLocales: context.supportedLocales,
        locale: context.locale,
      ),
    );
  }
}
