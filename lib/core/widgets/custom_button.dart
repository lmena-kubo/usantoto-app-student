import 'package:flutter/material.dart';
import 'package:santoto/config/config.dart';

class CustomButton extends StatelessWidget {
  final Function action;
  final String title;
  final Color? bgColor;
  final double paddingVertical;
  final double borderRadius;
  final Color? textColor;
  const CustomButton({super.key,
    required this.action,
    required this.title,
    this.bgColor,
    this.paddingVertical = 15,
    this.borderRadius = 26, this.textColor});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
        onTap: ()=>action(),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 0,vertical:paddingVertical),
          decoration: BoxDecoration(
            color: bgColor ?? AppColors.blueThird,
            borderRadius: BorderRadius.circular(borderRadius)
          ),
          child: Center(
            child: Text(
              title,
              style: TextStyles.poppins(size: 16,color: textColor ?? Colors.white),
            ),
          ),
        )
    );
  }
}
