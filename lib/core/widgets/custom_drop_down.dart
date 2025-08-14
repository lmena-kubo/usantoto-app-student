import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:ionicons/ionicons.dart';
import 'package:santoto/config/config.dart';

class CustomDropDown extends StatelessWidget {
  final List<String> items;
  final Function(String? option) onSelect;
  final String? value;
  final String hintText;
  final Icon? icon;
  final bool applyTranslate;
  const CustomDropDown({super.key, required this.items, required this.onSelect, required this.hintText, this.icon, required this.value,
    this.applyTranslate = false});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: icon != null ? Row(
            children: [
              icon!,
              const SizedBox(width: 10),
              Expanded(
                child: DropdownButton<String>(
                  hint: Text(hintText,
                  style: TextStyles.poppins(size: 14,color: AppColors.gray.withValues(alpha: .4)),),
                  value: value,
                  style: TextStyles.poppins(size: 14,color: Colors.black),
                  dropdownColor: Colors.white,
                  elevation: 1,
                  isExpanded: true,
                  underline: Container(),
                  icon: Icon(
                    Ionicons.chevron_down_outline,
                    size: 25,
                    color: AppColors.blueThird,
                  ),
                  onChanged: (String? value) => onSelect(value),
                  items: items.map<DropdownMenuItem<String>>((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(applyTranslate ? value.tr() : value),
                    );
                  }).toList(),
                ),
              ),
            ],
          ): DropdownButton<String>(
            hint: Text(hintText,
              style: TextStyles.poppins(size: 14,color: AppColors.gray.withValues(alpha: .4)),),
            value: value,
            style: TextStyles.poppins(size: 14,color: Colors.black),
            dropdownColor: Colors.white,
            elevation: 1,
            isExpanded: true,
            underline: Container(),
            icon: Icon(
              Ionicons.chevron_down_outline,
              size: 25,
              color: AppColors.blueThird,
            ),
            onChanged: (String? value) => onSelect(value),
            items: items.map<DropdownMenuItem<String>>((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(applyTranslate ? value.tr() : value),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height:2),
        Divider(
          color: value != null ? AppColors.bluePrimary :AppColors.gray.withValues(alpha: .5),
          height: 1,
        )
      ],
    );
  }
}
