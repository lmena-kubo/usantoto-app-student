import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:ionicons/ionicons.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';
import 'package:santoto/config/config.dart';
import 'package:santoto/features/feature_onboarding/login/domain/domain.dart';
import 'package:santoto/features/feature_stereo/domain/entities/entities.dart';
import 'package:santoto/features/feature_stereo/presentation/presentation.dart';
import 'package:santoto/features/feature_stereo/presentation/providers/source_provider.dart';

import '../../../../core/core.dart';
import '../../../../core/utils/strings_constants.dart';

class PodcastPage extends StatefulWidget {
  final Campus? campus;
  static const String routeName = 'podcast_page';
  const PodcastPage({super.key, required this.campus});

  @override
  State<PodcastPage> createState() => _PodcastPageState();
}

class _PodcastPageState extends State<PodcastPage> {

  late SourceProvider sourceProvider;

  final _refreshController = RefreshController(initialRefresh: false);
  int page = 0;
  final _searchController = TextEditingController();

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
        SmartRefresher(
          controller: _refreshController,
          onLoading: _onLoadingToRefresh,
          onRefresh: _pullToRefresh,
          enablePullDown: true,
          enablePullUp: sourceProvider.totalRows > sourceProvider.podcast.length,
          header: HeaderRefresh(),
          child: CustomScrollView(
            slivers: [
              SliverAppBar(
                  automaticallyImplyLeading: false,
                  floating: false,
                  expandedHeight: 240,
                  backgroundColor: Colors.transparent,
                  flexibleSpace: FlexibleSpaceBar(
                    centerTitle: true,
                    title: Container(),
                    background: Stack(
                      children: [
                        ClipRRect(
                          borderRadius: const BorderRadius.only(
                            bottomLeft: Radius.circular(30),
                            bottomRight: Radius.circular(30),
                          ),
                          child:  HeaderSimpleBack(title: "dive_into".tr(),
                              subTitle: "santoto_stereo".tr(), nameModule: "podcast".tr()),
                        ),
                      ],
                    ),
                  )
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.only(left: 20,right: 20,top: 10),
                  child: Column(
                    children: [
                      CustomTextField(
                        hintText: "search".tr(),
                        onChange: _onSearch,
                        showUnderlineBorder: false,
                        borderRadius: 20,
                        cursorColor: AppColors.blueThird,
                        textStyle: TextStyles.poppins(size: 16,color: AppColors.blueThird),
                        hintStyle: TextStyles.poppins(size: 16,color: AppColors.blueThird),
                        controller: _searchController,
                        suffixIcon: Icon(Ionicons.search_outline,size: 25,color:AppColors.blueThird),
                      ),
                      const SizedBox(height: 15)
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: !sourceProvider.isLoading ? sourceProvider.podcast.isNotEmpty ? Container(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: GridView.builder(
                    itemCount: sourceProvider.podcast.length,
                    shrinkWrap: true,
                    padding: EdgeInsets.only(bottom: 30),
                    physics: NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      childAspectRatio: 0.9,
                    ),
                    itemBuilder: (context, index) {
                      final podcast = sourceProvider.podcast[index];
                      return ItemPodcast(
                        marginRight: 0,
                        onSelect: _onSelectPodcast,
                        podcast: podcast,
                      );
                    },
                  ),
                ) : SizedBox(
                    height: MediaQuery.of(context).size.height * 0.5,
                    child: EmptyWidget(image: "ic_search_empty.svg", description: "not_results_found".tr())):
                Container(),
              ),
            ],
          ),
        ),
        Visibility(
            visible: sourceProvider.isLoading,
            child: LoadingProgress())
      ],
    );
  }

  _onSearch(String value){
    if(value.length%3==0 || value.isEmpty){
      sourceProvider.podcast.clear();
      sourceProvider.getSourcesByCampusService(
          campusId: widget.campus?.id??0,
          showError: (error)=>Utils().showSnackBar(context, message: error,fromError: true),
          filter: value,
          type: StringsConstants.podcast
      );
    }
  }

  _onSelectPodcast(SourceStereo podcast){}

  void _onLoadingToRefresh() async {
    await Future.delayed(const Duration(milliseconds: 800));
    page++;
    sourceProvider.getSourcesByCampusService(
        campusId: widget.campus?.id??0,
        showError: (error)=>Utils().showSnackBar(context, message: error,fromError: true),
        filter: _searchController.text,
        offset: page,
        type: StringsConstants.podcast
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
    sourceProvider.podcast.clear();
    sourceProvider.getSourcesByCampusService(
         campusId: widget.campus?.id??0,
        showError: (error)=>Utils().showSnackBar(context, message: error,fromError: true),
        type: StringsConstants.podcast
    );
  }

}
