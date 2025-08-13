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
        height: 80,
        child: Stack(
          children: [
            SvgPicture.asset("assets/svg/ic_back.svg",fit: BoxFit.fill),
            Center(
              child: Container(
                padding: EdgeInsets.only(right: 10,bottom: 5),
                child: Icon(
                  Ionicons.chevron_back_circle_outline,
                  size: 35,
                  color: Colors.white,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
