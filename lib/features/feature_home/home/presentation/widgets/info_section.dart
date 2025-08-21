import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:santoto/config/config.dart';
import 'package:santoto/core/core.dart';
import 'package:santoto/features/feature_home/feature_home.dart';
import 'package:santoto/features/feature_news/new.dart';
import 'package:santoto/features/feature_stereo/presentation/pages/pages.dart';

class InfoSection extends StatelessWidget {
  InfoSection({super.key});

  List<String> urlImages = [
    "https://www.shutterstock.com/image-vector/breaking-news-colorful-promotion-template-600nw-2522137259.jpg",
    "https://newslit.org/wp-content/uploads/2023/12/BreakingNews_Thumbnail.png",
    "https://cloudfront-us-east-1.images.arcpublishing.com/gray/GZXYVYBQSBAYNO5QVFA3QVRUOE.jpg"
  ];

  List<String> descs = [
    "Santoto Tunja, aliado estratégico en ExploEmpleo Comfaboy 2025",
    "Cosas que no sabías del Papa León XIV",
    "Santoto Tunja, aliado estratégico en ExploEmpleo Comfaboy 2025"
  ];

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          color: AppColors.gray.withValues(alpha: .2),
          padding: EdgeInsets.symmetric(vertical: 25),
          margin: EdgeInsets.only(bottom: 25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap:()=>context.pushNamed(NewsPage.routeName),
                      child: Container(
                        color: Colors.transparent,
                        child: Text(
                          "info_new_tomas",
                          style: TextStyles.poppins(size: 14,color: AppColors.bluePrimary,fontWeight: AppFonts.semiBold,
                              decoration: TextDecoration.underline,decorationColor: AppColors.bluePrimary),
                        ).tr(),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Icon(
                      Icons.arrow_forward_ios,
                      size: 15,
                      color: AppColors.bluePrimary,
                    )
                  ],
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 168,
                child: ListView.builder(
                    padding: EdgeInsets.only(left: 32),
                    scrollDirection: Axis.horizontal,
                    itemCount: urlImages.length,
                    shrinkWrap: true,
                    itemBuilder: (context,index){
                      return TargetInfo(url: urlImages[index], desc: descs[index]);
                    }),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
        Positioned(
          bottom: 0,
          right: 32,
          child: CustomRoundButton(image: "ic_audio.svg", action: ()=>_goToAudio(context),bgColor: AppColors.blueThird,),
        )
      ],
    );
  }

  _goToAudio(BuildContext context){
    context.pushNamed(StereoPage.routeName);
  }
}
