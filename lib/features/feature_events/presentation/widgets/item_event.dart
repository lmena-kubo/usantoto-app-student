import 'package:flutter/material.dart';
import 'package:santoto/config/config.dart';
import 'package:santoto/core/core.dart';

class ItemEvent extends StatelessWidget {
  final Function onSelect;
  const ItemEvent({super.key, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ()=>onSelect(),
      child: Container(
        width: double.infinity,
        margin: EdgeInsets.only(bottom: 22),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10)
        ),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 8,right: 8,top: 8,bottom: 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network("",width: double.infinity,height: 191,fit: BoxFit.cover,
                      errorBuilder: (_,__,___){
                      return PlaceHolderImage(height:191,width: double.infinity,);
                    },),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    "Consejo Académico Particular",
                    style: TextStyles.poppins(size: 16,color: AppColors.bluePrimary,
                        fontWeight: AppFonts.semiBold),
                  ),
                  Text(
                    "Vicerrectoría Académica",
                    style: TextStyles.poppins(size: 16,color: AppColors.bluePrimary),
                  ),

                ],
              ),
            ),
            Align(
              alignment: Alignment.topRight,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 16,vertical: 8),
                constraints: BoxConstraints(
                  maxWidth: 80,
                  minWidth: 70
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: AppColors.green
                ),
                child: Center(
                  child: Text(
                    "Hoy",
                    style: TextStyles.poppins(size: 14,color: Colors.white,fontWeight: AppFonts.semiBold),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
