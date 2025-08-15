import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';
import 'package:santoto/config/config.dart';
import 'package:santoto/core/core.dart';
import 'package:santoto/features/feature_onboarding/login/domain/entities/entities.dart';
import 'package:santoto/features/feature_stereo/domain/entities/entities.dart';
import 'package:santoto/features/feature_stereo/presentation/presentation.dart';
import 'package:santoto/features/feature_stereo/presentation/providers/source_provider.dart';

class DetailSourcePage extends StatefulWidget {
  static const String routeName = 'detail_podcast_page';
  final String flagSource;
  final SourceStereo source;
  final Campus? campus;
  const DetailSourcePage({super.key, required this.source, this.campus, required this.flagSource});

  @override
  State<DetailSourcePage> createState() => _DetailSourcePageState();
}

class _DetailSourcePageState extends State<DetailSourcePage> {

  late SourceProvider sourceProvider;
  final _refreshController = RefreshController(initialRefresh: false);
  int page = 0;

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_){
      _clearForRefresh();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    sourceProvider = Provider.of<SourceProvider>(context);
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
            Expanded(
              child: SmartRefresher(
                controller: _refreshController,
                onLoading: _onLoadingToRefresh,
                onRefresh: _pullToRefresh,
                enablePullDown: true,
                enablePullUp: sourceProvider.totalRows-1 > sourceProvider.sourcesDetail.length,
                header: HeaderRefresh(),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      HeaderBackImage(
                          image: sourceProvider.detailSource?.image??"",
                          title: "dive_into".tr(),
                          fromImageNetwork: true,
                          subTitle: "santoto_stereo".tr(),
                      ),
                      const SizedBox(height: 16),
                      ItemActionsSource(sourceStereo: sourceProvider.detailSource),
                      const SizedBox(height: 16),
                      ListView.builder(
                          itemCount: sourceProvider.sourcesDetail.length,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemBuilder: (context,index){
                            return ItemSourcePlayList(sourceStereo: sourceProvider.sourcesDetail[index],
                            onSelect: _onSelectPodcast);
                          }),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              )
            )
          ],
        ),
        Visibility(
            visible: sourceProvider.isLoading,
            child: LoadingProgress())
      ],
    );
  }

  _onSelectPodcast(SourceStereo podcast){

  }

  void _onLoadingToRefresh() async {
    await Future.delayed(const Duration(milliseconds: 800));
    page++;
    sourceProvider.getSourcesByCampusService(
        campusId: widget.campus?.id??0,
        showError: (error)=>Utils().showSnackBar(context, message: error,fromError: true),
        offset: page,
        sourceSelected: widget.source,
        type:widget.flagSource,
    );
    _refreshController.loadComplete();
  }

  void _pullToRefresh() async {
    await Future.delayed(const Duration(milliseconds: 800));
    _clearForRefresh();
    _refreshController.refreshCompleted();
  }

  void _clearForRefresh() {
    page = 0;
    sourceProvider.detailSource = null;
    sourceProvider.sourcesDetail.clear();
    sourceProvider.getSourceDetail(
        showError: (error)=>Utils().showSnackBar(context, message: error,fromError: true),
        idSource: widget.source.id,
        after: (){
          sourceProvider.getSourcesByCampusService(
            showError: (error)=>Utils().showSnackBar(context, message: error,fromError: true),
            campusId: widget.campus?.id??0,
            sourceSelected: widget.source,
            type: widget.flagSource,
          );
        }
    );
  }
}
