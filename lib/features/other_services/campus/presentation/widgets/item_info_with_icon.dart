import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../../config/theme/app_colors.dart';
import '../../../../../config/theme/text_styles.dart';

class ItemInfoWithIcon extends StatelessWidget {
  final String title;
  final String value;
  final String? image;
  final Color? valueColor;
  final VoidCallback? actionValue;
  final double? withImage;
  final double? heightImage;

  const ItemInfoWithIcon({
    super.key,
    required this.title,
    required this.value,
    this.image,
    this.valueColor,
    this.actionValue,
    this.withImage,
    this.heightImage,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (image != null)
          Container(
            width: withImage ?? 24,
            height: heightImage ?? 24,
            padding: const EdgeInsets.all(2),
            child: SvgPicture.asset(
              'assets/svg/$image',
              colorFilter: const ColorFilter.mode(
                AppColors.blueThird,
                BlendMode.srcIn,
              ),
            ),
          ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyles.poppins(
                  size: 14,
                  color: AppColors.bluePrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              GestureDetector(
                onTap: actionValue,
                child: Text(
                  value,
                  style: TextStyles.poppins(
                    size: 13,
                    color: valueColor ?? AppColors.blueFour,
                    fontWeight: FontWeight.w400,
                    decoration: actionValue != null ? TextDecoration.underline : null,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}