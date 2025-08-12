import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:santoto/config/config.dart';
import 'package:santoto/core/core.dart';
import 'package:santoto/core/widgets/header_simple_back.dart';
import 'package:santoto/features/feature_events/presentation/presentation.dart';

class DetailEventPage extends StatefulWidget {
  static const String routeName = 'detail_event';
  const DetailEventPage({super.key});

  @override
  State<DetailEventPage> createState() => _DetailEventPageState();
}

class _DetailEventPageState extends State<DetailEventPage> {

  late EventProvider eventProvider;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGround,
      body: SafeArea(child: _body()),
    );
  }

  Widget _body(){
    return Stack(
      children: [
        Column(
          children: [
            Expanded(child: SingleChildScrollView(
              child: Column(
                children: [
                  HeaderSimpleBack(title: "live_each".tr(),
                      subTitle: "santoto_event".tr(), nameModule: "Nombre evento"),
                  const SizedBox(height: 24),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.network("",width: double.infinity,height: 191,fit: BoxFit.cover,
                          errorBuilder: (_,__,___){
                            return PlaceHolderImage(width: double.infinity, height: 191);
                          },),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Text(
                              "${"date".tr()}:",
                              style: TextStyles.poppins(size: 15,color: AppColors.bluePrimary,fontWeight: AppFonts.semiBold),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              "02/03/2025",
                              style: TextStyles.poppins(size: 15,color: AppColors.bluePrimary),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Text(
                              "${"schedule_hour".tr()}:",
                              style: TextStyles.poppins(size: 15,color: AppColors.bluePrimary,fontWeight: AppFonts.semiBold),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              "2:00 pm - 4:00 pm",
                              style: TextStyles.poppins(size: 15,color: AppColors.bluePrimary),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Text(
                              "${"place".tr()}:",
                              style: TextStyles.poppins(size: 15,color: AppColors.bluePrimary,fontWeight: AppFonts.semiBold),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              "Edificio Jorge Barón",
                              style: TextStyles.poppins(size: 15,color: AppColors.bluePrimary),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Text(
                              "${"organizer".tr()}:",
                              style: TextStyles.poppins(size: 15,color: AppColors.bluePrimary,fontWeight: AppFonts.semiBold),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              "Vicerrectoría académica",
                              style: TextStyles.poppins(size: 15,color: AppColors.bluePrimary),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Text(
                              "${"directed_to".tr()}:",
                              style: TextStyles.poppins(size: 15,color: AppColors.bluePrimary,fontWeight: AppFonts.semiBold),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              "Estudiantes",
                              style: TextStyles.poppins(size: 15,color: AppColors.bluePrimary),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          "Reunión del consejo académico Santotomasinos para todos los programas de la universidad, ven y disfruta un agradable momento en tu campus.",
                          style: TextStyles.poppins(size: 15,color: AppColors.bluePrimary),
                        ),
                        const SizedBox(height: 24),
                        Center(
                          child: SizedBox(
                            width: 150,
                            child: CustomButton(action: _assist, title: "assist".tr(),paddingVertical: 5,),
                          ),
                        ),
                        const SizedBox(height: 30),
                      ],
                    ),
                  )
                ],
              ),
            ))
          ],
        )
      ],
    );
  }

  _assist(){}
}
