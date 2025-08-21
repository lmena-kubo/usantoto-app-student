
import 'package:flutter/material.dart';

import '../../config/config.dart';

class ItemListSelect extends StatelessWidget {
  final String name;
  final bool isSelect;
  const ItemListSelect({super.key, required this.name, required this.isSelect});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 5),
      margin: EdgeInsets.only(bottom: 10),
      color: Colors.transparent,
      width: double.infinity,
      child: Row(
        children: [
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelect ? AppColors.blueThird : Colors.white,
                border: Border.all(color: isSelect ? AppColors.blueThird : AppColors.gray3,
                  width: 1,)
            ),
            child: isSelect ? Center(
              child: Icon(
                Icons.check,
                size: 15,
                color: Colors.white,
              ),
            ) : null,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              name,
              textAlign: TextAlign.start,
              style: TextStyles.poppins(size: 15,color: AppColors.bluePrimary),
            ),
          )
        ],
      ),
    );
  }
}
