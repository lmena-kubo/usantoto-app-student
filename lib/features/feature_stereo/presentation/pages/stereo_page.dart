import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:ionicons/ionicons.dart';
import 'package:provider/provider.dart';
import 'package:santoto/config/config.dart';
import 'package:santoto/core/utils/strings_constants.dart';
import 'package:santoto/features/feature_stereo/domain/domain.dart';
import 'package:santoto/features/feature_stereo/presentation/presentation.dart';

import '../../../../core/core.dart';

class StereoPage extends StatefulWidget {
  static const String routeName = 'stereo_page';
  const StereoPage({super.key});

  @override
  State<StereoPage> createState() => _StereoPageState();
}

class _StereoPageState extends State<StereoPage> with WidgetsBindingObserver  {

  late StereoProvider stereoProvider;

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_){
      stereoProvider.onAirStereo = false;
      stereoProvider.podcasts.clear();
      stereoProvider.programs.clear();
      _initServices();
    });
    WidgetsBinding.instance.addObserver(this);
    super.initState();
  }

  @override
  void dispose() {
    StreamingService.instance.dispose();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.resumed:
        _manageStream();
        break;
      case AppLifecycleState.inactive:
        print("app in inactive");
        break;
      case AppLifecycleState.paused:
      //assetsAudioPlayer.pause();
        print("app in paused");
        break;
      case AppLifecycleState.detached:
        print("app in detached");
        break;
      default:
        break;

    }
  }

  @override
  Widget build(BuildContext context) {
    stereoProvider = Provider.of<StereoProvider>(context);
    return Scaffold(
      backgroundColor: AppColors.backGround,
      body: SafeArea(top: false, child: _body()),
    );
  }

  Widget _body(){
    return Stack(
      children: [
        Column(
          children: [
            Expanded(child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment:CrossAxisAlignment.start,
                children: [
                  _buildHeader(),
                  const SizedBox(height: 20),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "select_you_campus",
                          style: TextStyles.poppins(size: 15,color: AppColors.bluePrimary,fontWeight: AppFonts.medium),
                        ).tr(),
                        CustomDropDown(
                          items: stereoProvider.streamCampus.map((stream)=>stream.campus!.name).toList()??[],
                          onSelect:_onSelectCampus,
                          value:stereoProvider.campusStreamSelected?.campus?.name,
                          hintText: "select".tr(),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  !stereoProvider.isLoading ? stereoProvider.programs.isEmpty && stereoProvider.podcasts.isEmpty ?
                  SizedBox(
                      width: double.infinity,
                      height: MediaQuery.of(context).size.height *.3,
                      child: EmptyWidget(image: "ic_search_empty.svg", description: "not_results_found".tr()))
                      : Column(
                        children: [
                          Visibility(
                            visible: stereoProvider.podcasts.isNotEmpty,
                            child: Column(
                              children: [
                                Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 20),
                                  child:_buildNameSection(nameSection: "podcast".tr(),
                                      goToSection: _goToPodcast),
                                ),
                                const SizedBox(height: 19),
                                SizedBox(
                                  width: double.infinity,
                                  height: 190,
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
                              ],
                            ),
                          ),
                          Visibility(
                            visible: stereoProvider.programs.isNotEmpty,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 20),
                                  child:_buildNameSection(nameSection: "programs".tr(),
                                      goToSection: _goToPrograms),
                                ),
                                const SizedBox(height: 19),
                                SizedBox(
                                  width: double.infinity,
                                  height: 190,
                                  child: ListView.builder(
                                      itemCount: stereoProvider.programs.length,
                                      padding: EdgeInsets.only(left: 32),
                                      shrinkWrap: true,
                                      scrollDirection: Axis.horizontal,
                                      itemBuilder: (context,index){
                                        return ItemProgram(onSelect: _onSelectProgram,
                                            program: stereoProvider.programs[index]);
                                      }),
                                ),
                                const SizedBox(height: 32),
                              ],
                            ),
                          ),
                        ],
                  ) : Container()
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

  _onSelectCampus(String? value){
    stereoProvider.onSelectCampus(value??"");
    if(stereoProvider.campusStreamSelected!=null){
      stereoProvider.podcasts.clear();
      stereoProvider.programs.clear();
      if(stereoProvider.onAirStereo) _playStream();
      stereoProvider.getSourcesByCampusService(
          showError: (error)=> Utils().showSnackBar(context, message: error,fromError: true),
          campusId: stereoProvider.campusStreamSelected?.campus?.id??0
      );
    }
  }

  _manageStream(){
    if(stereoProvider.onAirStereo){
      _playStream();
    }else{
      _pauseStream();
    }
  }

  _playStream(){
    StreamingService.instance.play(
        urlStreaming: stereoProvider.campusStreamSelected?.url??"",
        customPlayPause: (_){
          stereoProvider.onAirStereo = !stereoProvider.onAirStereo;
          _manageStream();
        },
        showError: (error)=>Utils().showSnackBar(context, message: error,fromError: true),
      whenComplete: ()=> stereoProvider.onAirStereo = true
    );
  }

  _pauseStream(){
    stereoProvider.onAirStereo = false;
    StreamingService.instance.pause();
  }

  _onSelectPodcast(SourceStereo source){
    _pauseStream();
    context.pushNamed(DetailSourcePage.routeName,
    extra: {"source":source,"campus":stereoProvider.campusStreamSelected?.campus,
    "flagSource":StringsConstants.podcast}).then((_)=>_playStream());
  }

  _onSelectProgram(SourceStereo source){
    _pauseStream();
    context.pushNamed(DetailSourcePage.routeName,
        extra: {"source":source,"campus":stereoProvider.campusStreamSelected?.campus,
          "flagSource":StringsConstants.program}).then((_)=>_playStream());
  }

  _goToPodcast(){
    _pauseStream();
    context.pushNamed(PodcastPage.routeName,extra: {
      "campus":stereoProvider.campusStreamSelected?.campus
    }).then((_)=>_playStream());
  }

  _goToPrograms(){
    _pauseStream();
    _pauseStream();
    context.pushNamed(ProgramsPage.routeName, extra: {
          "campus":stereoProvider.campusStreamSelected?.campus
        }).then((_)=>_playStream());
  }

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

  Widget _buildHeader(){
    return Stack(
      children: [
        HeaderBackImage(image: "header_stereo.png", title: "welcome_to".tr(), subTitle: "stereo_santoto".tr()),
        Positioned(
          right: 20,
          top: 100,
          child: GestureDetector(
            onTap: (){
              stereoProvider.onAirStereo = !stereoProvider.onAirStereo;
              _manageStream();
            },
            child: SvgPicture.asset(stereoProvider.onAirStereo ? "assets/svg/ic_air_on.svg" :"assets/svg/ic_air_off.svg",width: 25,height: 25,),
          ),
        )
      ],
    );
  }

  _initServices(){
    stereoProvider.getStreamsCampusService(
        showError: (error)=> Utils().showSnackBar(context, message: error,fromError: true),
        after: (){
          if(stereoProvider.campusStreamSelected != null){
            stereoProvider.onAirStereo = true;
            _manageStream();
            stereoProvider.getSourcesByCampusService(
                showError: (error)=> Utils().showSnackBar(context, message: error,fromError: true),
                campusId: stereoProvider.campusStreamSelected?.campus?.id??0
            );
          }else{
            stereoProvider.isLoading = false;
          }
        });
  }


}
