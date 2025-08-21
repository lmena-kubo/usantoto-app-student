
import 'dart:convert';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:santoto/core/utils/secure_storage.dart';
import 'package:santoto/features/feature_onboarding/feature_onboarding.dart';
import 'package:santoto/features/feature_onboarding/login/domain/domain.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../config/theme/theme.dart';

class Utils {

  final secureStorage = SecureStorage();

  Future<User?> getDataUser() async {
    String dataUser = await secureStorage.readDataUser();
    if(dataUser == "") return null;
    final json = jsonDecode(dataUser);
    return UserMapper.userJsonToEntity(json);
  }


  List<String> parserStringList(String rawString){
    if(rawString == "") return [];
    List<dynamic> parsedList = jsonDecode(rawString);
    List<String> listString = parsedList.map((e) => e.toString()).toList();
    return listString;
  }

  String describeDate(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final target = DateTime(date.year, date.month, date.day);
    final difference = target.difference(today).inDays;

    if (difference == 0) return "Hoy";
    if (difference == 1) return "Mañana";
    if (difference == 2) return "2 días";
    if (difference == 3) return "3 días";
    if (difference == 4) return "4 días";
    if (difference == 5) return "5 días";
    if (difference == 6) return "6 días";

    // Si cae el próximo fin de semana
    if (difference <= 7 && (target.weekday == DateTime.saturday || target.weekday == DateTime.sunday)) {
      return "Este FDS";
    }

    // Entre 7 y 13 días desde hoy
    if (difference >= 7 && difference <= 13) {
      return "Prox. semana";
    }

    if (difference > 13 && difference <= 30) {
      return "Este mes";
    }

    if (difference < 0) {
      return "Ya paso";
    }

    return dateFormatPattern(date.toString(), "dd MMM yy");
  }


  String upperFirstCase(String string){
    if(string == "") return "";
    String lowerCase = string.toLowerCase();
    String result = lowerCase.replaceFirst(lowerCase[0], lowerCase[0].toUpperCase()) ;
    return result;
  }

  String dateFormatPattern(String date,String pattern){
    if(date == "") return '';
    DateTime date2 = DateTime.parse(date);
    var outputFormat = DateFormat(pattern, 'es_CO');
    var outputDate = outputFormat.format(date2.toLocal());
    return outputDate;
  }

  Future<String> getVersion()async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    String version = packageInfo.version;
    return version;
  }

  goToPageWeb(String url,BuildContext context) async {
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    } else {
      showSnackBar(context, message: 'not_open_url'.tr(),fromError: true);
    }
  }


  openWhatsapp({required String text,required String number}) async {
    var url = "whatsapp://send?text=${Uri.encodeFull(text)}&phone=57$number";//phone=57$number& se le quita pho si debe escoger a quien emviarlo
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url) );
    } else {
      final urlWeb = 'https://wa.me/?text=${Uri.encodeComponent(text)}&phone=57$number';
      if (await canLaunchUrl(Uri.parse(urlWeb))) {
        await launchUrl(Uri.parse(urlWeb) );
      }
    }
  }

  bool validateURL(String url) {
    String patternUrl = r'^https?:\/\/[\w\-]+(\.[\w\-]+)+[/#?]?.*$';
    RegExp regExp = RegExp(patternUrl);
    if(url.isEmpty)return false;
    if(regExp.hasMatch(url)){
      return true;
    } else {
      return false;
    }
  }

 /* Future<void> showBottomSheet(BuildContext context,
      String title,{String assetHeader = 'assets/svg/circle_human_help.svg',double ilustrationHeight = 80, required Widget body}) async {
    return await CDTemplateBottomSheet.show(
      context: context,
      illustrationHeight: ilustrationHeight,
      svgAssetPath: assetHeader,
      title: title,
      body: body,
    );
  }*/

  showSnackBar(BuildContext context,{bool fromError = false, required String message}){
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message), backgroundColor:!fromError ? AppColors.success : AppColors.error));
  }

  String convertMinutesToDuration(int minutes) {
    final totalSeconds = minutes * 60;
    final hours = totalSeconds ~/ 3600;
    final remainingSeconds = totalSeconds % 3600;
    final mins = remainingSeconds ~/ 60;
    final seconds = remainingSeconds % 60;

    String twoDigits(int n) => n.toString().padLeft(2, '0');

    return '${twoDigits(hours)}:${twoDigits(mins)}:${twoDigits(seconds)}';
  }

  goToPushAndRemoveUntil(BuildContext context,Widget page) {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => page),
          (Route<dynamic> route) => false,
    );
  }

}