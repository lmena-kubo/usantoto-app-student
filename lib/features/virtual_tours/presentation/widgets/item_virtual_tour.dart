import 'package:flutter/material.dart';
import 'package:santoto/config/theme/app_colors.dart';
import 'package:santoto/config/theme/text_styles.dart';
import 'package:santoto/features/other_services/campus/domain/entities/campus.dart';

class ItemVirtualTour extends StatelessWidget {
  final Campus tour;
  final VoidCallback onTap;

  const ItemVirtualTour({
    super.key,
    required this.tour,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Stack(
        children: [
          Container(
            color: Colors.transparent,
            padding: const EdgeInsets.only(left: 8, top: 24, bottom: 24),
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Imagen del recorrido virtual
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(12),
                      bottomLeft: Radius.circular(12),
                    ),
                    child: Image.network(
                      tour.imageUrl,
                      width: 60,
                      height: 60,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: 60,
                          height: 60,
                          color: AppColors.blueThird.withOpacity(0.2),
                          child: const Icon(Icons.image_not_supported, color: AppColors.blueThird),
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Información del recorrido virtual
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          tour.name,
                          style: TextStyles.poppins(
                            size: 16,
                            color: AppColors.bluePrimary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Recorrido virtual disponible',
                          style: TextStyles.poppins(
                            size: 12,
                            color: Colors.black87,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: 0,
            right: 0,
            bottom: 0,
            child: Container(
              width: 40,
              height: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.blueThird,
                borderRadius: const BorderRadius.only(
                  topRight: Radius.circular(12),
                  bottomRight: Radius.circular(12),
                ),
              ),
              child: const Icon(
                Icons.chevron_right,
                color: Colors.white,
                size: 30,
              ),
            ),
          ),
        ],
      ),
    );
  }
}