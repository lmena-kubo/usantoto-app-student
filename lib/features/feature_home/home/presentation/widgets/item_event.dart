import 'package:flutter/material.dart';
import 'package:santoto/config/config.dart';


class ItemEvent extends StatelessWidget {
  const ItemEvent({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Row(
        children: [
          Container(
            height: 50,
            padding: EdgeInsets.symmetric(horizontal: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(topLeft: Radius.circular(20),bottomLeft:  Radius.circular(20)),
              color: AppColors.green
            ),
            child: Center(
              child: Text(
                "20 may.",
                style: TextStyles.poppins(size: 12,color: Colors.white,fontWeight: AppFonts.medium),
              ),
            ),
          ),
          Container(
            height: 50,
            padding: EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.only(topRight: Radius.circular(20),bottomRight:  Radius.circular(20)),
                color: Colors.white
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Consejo Académico Particular",
                  style: TextStyles.poppins(size: 12,color: AppColors.gray,fontWeight: AppFonts.semiBold),
                ),
                Text(
                  "Vicerrectoría Académica",
                  style: TextStyles.poppins(size: 12,color: AppColors.gray,),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
