import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:ionicons/ionicons.dart';
import 'package:provider/provider.dart';
import 'package:santoto/config/theme/theme.dart';
import 'package:santoto/features/feature_events/event.dart';
import 'package:santoto/features/feature_stereo/domain/domain.dart';
import 'package:santoto/features/feature_stereo/presentation/presentation.dart';
import 'package:santoto/features/feature_stereo/presentation/widgets/item_program.dart';

import '../../../../core/core.dart';

class StereoPage extends StatefulWidget {
  static const String routeName = 'stereo_page';
  const StereoPage({super.key});

  @override
  State<StereoPage> createState() => _StereoPageState();
}

class _StereoPageState extends State<StereoPage> {

  late StereoProvider stereoProvider;


  @override
  Widget build(BuildContext context) {
    stereoProvider = Provider.of<StereoProvider>(context);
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
                      subTitle: "santoto_event".tr(), nameModule: "Stero"),
                  const SizedBox(height: 20),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child:_buildNameSection(nameSection: "podcast".tr(),
                        goToSection: _goToPodcast),
                  ),
                  const SizedBox(height: 19),
                  SizedBox(
                    width: double.infinity,
                    height: 150,
                    child: ListView.builder(
                        itemCount: stereoProvider.podcasts.length,
                        padding: EdgeInsets.only(left: 32),
                        shrinkWrap: true,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context,index){
                          return ItemPodcast(onSelect: _onSelectPodcast,
                              podcast: stereoProvider.podcasts[index]);
                        }),
                  ),
                  const SizedBox(height: 32),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child:_buildNameSection(nameSection: "programs".tr(),
                        goToSection: _goToPodcast),
                  ),
                  const SizedBox(height: 19),
                  SizedBox(
                    width: double.infinity,
                    height: 150,
                    child: ListView.builder(
                        itemCount: stereoProvider.programs.length,
                        padding: EdgeInsets.only(left: 32),
                        shrinkWrap: true,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context,index){
                          return ItemProgram(onSelect: _onSelectProgram,
                              program: stereoProvider.programs[index]);
                        }),
                  )
                ],
              ),
            ))
          ],
        ),
        Visibility(
          visible: stereoProvider.isLoading,
          child: LoadingProgress(),
        )
      ],
    );
  }

  _onSelectPodcast(Podcast podcast){}

  _onSelectProgram(Program program){}

  _goToPodcast(){}

  _buildNameSection({required String nameSection,required Function goToSection}){
    return GestureDetector(
      onTap: ()=>goToSection(),
      child: Row(
        children: [
          Text(
            nameSection,
            style: TextStyles.poppins(size: 16,color: AppColors.bluePrimary,
            fontWeight: AppFonts.bold),
          ),
          const SizedBox(width: 8),
          Icon(
            Ionicons.chevron_forward_outline,
            size: 20,
            color: AppColors.bluePrimary,
          )
        ],
      ),
    );
  }
}
