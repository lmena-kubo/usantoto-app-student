import 'package:flutter/material.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';

import '../../config/theme/theme.dart';

class HeaderRefresh extends StatelessWidget {
  final bool? light;
  const HeaderRefresh({super.key, this.light});

  @override
  Widget build(BuildContext context) {
    return WaterDropHeader(
        waterDropColor: AppColors.bluePrimary,
        complete: Container(), failed: Container(),
        refresh: SizedBox(
        width: 25.0,
        height: 25.0,
      child:  CircularProgressIndicator(strokeWidth: 2.0,color: light != null ? Colors.white : AppColors.bluePrimary,),
    ));
  }
}