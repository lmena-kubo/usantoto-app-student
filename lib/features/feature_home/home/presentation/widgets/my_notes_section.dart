import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:santoto/config/config.dart';
import 'package:santoto/core/widgets/custom_round_button_add.dart';


class MyNotesSection extends StatelessWidget {
  const MyNotesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: AppColors.bluePrimary,
      padding: EdgeInsets.symmetric(horizontal: 32,vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "my_notes",
            style: TextStyles.poppins(size: 14,color: Colors.white),
          ).tr(),
          const SizedBox(height: 8),
          Row(
            children: [
              CustomRoundButtonAdd(image: 'ic_notes.svg', add: _addNote,bgColor: Colors.white,),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  "my_notes_desc",
                  style: TextStyles.poppins(size: 12,color: Colors.white),
                ).tr(),
              )
            ],
          )
        ],
      ),
    );
  }
  _addNote(){}
}
