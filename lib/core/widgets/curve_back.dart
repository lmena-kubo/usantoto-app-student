import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ionicons/ionicons.dart';

class CurveBack extends StatelessWidget {
  final Function back;
  const CurveBack({super.key, required this.back});

  @override
  Widget build(BuildContext context) {
      return GestureDetector(
      onTap: ()=>back(),
      child: SizedBox(
        width: 73,
        height: 110,
        child: Stack(
          children: [
            SvgPicture.asset("assets/svg/curve_right.svg",fit: BoxFit.fill),
            Container(
              alignment: Alignment.centerLeft,
              padding: EdgeInsets.only(left: 10),
              child: Icon(
                Ionicons.chevron_forward_circle_outline,
                size: 30,
                color: Colors.white,
              ),
            )
          ],
        ),
      ),
    );
  }
}
