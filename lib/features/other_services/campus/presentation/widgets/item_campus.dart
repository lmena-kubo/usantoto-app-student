import 'package:flutter/material.dart';
import 'package:santoto/config/theme/app_colors.dart';
import 'package:santoto/config/theme/text_styles.dart';
import 'package:santoto/features/other_services/campus/domain/entities/campus.dart';

class ItemCampus extends StatelessWidget {
  final Campus campus;
  final VoidCallback onTap;

  const ItemCampus({
    super.key,
    required this.campus,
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
            padding: EdgeInsets.only(left: 8, top: 24, bottom: 24),
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Imagen del campus
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(12),
                      bottomLeft: Radius.circular(12),
                    ),
                    child: Image.network(
                      campus.imageUrl,
                      width: 40,
                      height: 40,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: 40,
                          height: 40,
                          color: AppColors.blueThird.withOpacity(0.2),
                          child: const Icon(Icons.image_not_supported, color: AppColors.blueThird),
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Información del campus
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          campus.name,
                          style: TextStyles.poppins(
                            size: 16,
                            color: AppColors.bluePrimary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        _buildInfoRow('Dirección: ${campus.address}'),
                        _buildInfoRow('Teléfono: ${campus.phone}'),
                        _buildInfoRow('Horario: ${campus.schedule}'),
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

  Widget _buildInfoRow(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 2),
      child: Text(
        text,
        style: TextStyles.poppins(
          size: 12,
          color: Colors.black87,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}