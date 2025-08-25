import 'package:flutter/material.dart';
import 'package:ionicons/ionicons.dart';
import 'package:santoto/config/config.dart';

class ItemDate extends StatelessWidget {
  final String title;
  final String? date;
  final Function onSelect;
  const ItemDate({super.key, this.date, required this.onSelect, required this.title});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ()=>onSelect(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyles.poppins(size: 15,color: AppColors.blueSecondary,fontWeight: AppFonts.semiBold),
          ),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(left: 16,right:14,top: 12,bottom: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20)
            ),
            child: Center(
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      date ?? "dd/mm/aaa",
                      style: TextStyles.poppins(size: 14,color: date != null ? AppColors.bluePrimary : AppColors.gray3),
                    ),
                  ),
                  const SizedBox(width: 5),
                  Icon(
                    Ionicons.calendar,
                    size: 20,
                    color: AppColors.blueThird,
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
