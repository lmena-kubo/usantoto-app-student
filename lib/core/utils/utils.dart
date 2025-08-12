
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:santoto/core/utils/secure_storage.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../config/theme/theme.dart';

class Utils {

  final secureStorage = SecureStorage();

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

}