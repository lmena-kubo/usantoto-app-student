import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

import '../../../config/theme/theme.dart';


class CDBottomSheetSimple {

  static Future<void> show(BuildContext context,{required Widget body,required String title}) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: CdBottomSheetSimple(body: body, title: title)
      ),
    );
  }

}

class CdBottomSheetSimple extends StatelessWidget {
  final Widget body;
  final String title;
  const CdBottomSheetSimple({super.key, required this.body, required this.title});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 16,vertical: 10),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: Colors.white
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: TextStyles.poppins(size: 15,color: AppColors.blueSecondary,fontWeight: AppFonts.medium),
                    textAlign: TextAlign.center,
                  ),
                ),
                GestureDetector(
                  onTap: () => context.pop(),
                  child: SvgPicture.asset('assets/svg/close.svg'),
                ),
              ],
            ),
            const SizedBox(height: 10),
            body
          ],
        ),
      ),
    );
  }
}
