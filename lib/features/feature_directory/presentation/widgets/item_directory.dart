import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:santoto/config/config.dart';
import 'package:santoto/core/core.dart';
import 'package:santoto/features/feature_directory/directory.dart';

class ItemDirectory extends StatelessWidget {
  final Directory directory;
  final Function(Directory directory) onSelect;
  const ItemDirectory({super.key, required this.directory, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ()=>onSelect(directory),
      child: Container(
        width: double.infinity,
        margin: EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 18),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Colors.white
        ),
        child: Row(
          children: [
            ClipRRect(
                borderRadius: BorderRadius.circular(100),
                child: Image.network(directory.image,width: 40,height: 40,fit: BoxFit.cover,
                errorBuilder: (_,__,___){
                  return PlaceHolderImage(width: 40, height: 40);
                },)),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    Utils().upperFirstCase(directory.name),
                    style: TextStyles.poppins(size: 12,color: AppColors.bluePrimary,
                    fontWeight: AppFonts.semiBold),
                  ),
                  Text(
                    directory.email,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyles.poppins(size: 12,color: AppColors.bluePrimary),
                  ),
                  Text(
                    directory.phone,
                    style: TextStyles.poppins(size: 12,color: AppColors.bluePrimary,
                        fontWeight: AppFonts.medium),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Row(
              children: [
                GestureDetector(
                  onTap: ()=>_onSelectSMS(context),
                  child: SvgPicture.asset("assets/svg/ic_sms.svg",width: 21,height: 21)
                ),
                const SizedBox(width: 15),
                directory.enableWhatsapp && directory.wppPhone !="" ? GestureDetector(
                    onTap: ()=>_onSelectWP(context),
                    child: SvgPicture.asset("assets/svg/ic_wp.svg",width: 21,height: 21)
                ): Container(),
              ],
            )
          ],
        ),
      ),
    );
  }
  
  _onSelectSMS(BuildContext context){
    context.pushNamed(ContactPage.routeName,
    extra: {"directory":directory});
  }
  
  _onSelectWP(BuildContext context){
    Utils().openWhatsapp(text: "", number: directory.wppPhone);
  }
}
