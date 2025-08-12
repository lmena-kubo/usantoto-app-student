import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ionicons/ionicons.dart';

class NextTour extends StatelessWidget {
  final Function next;
  const NextTour({super.key, required this.next});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ()=>next(),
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
