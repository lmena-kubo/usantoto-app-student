import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:ionicons/ionicons.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';
import 'package:santoto/features/feature_onboarding/feature_onboarding.dart';
import 'package:santoto/features/feature_stereo/presentation/widgets/item_program.dart';

import '../../../../config/config.dart';
import '../../../../core/core.dart';
import '../../../../core/utils/strings_constants.dart';
import '../../domain/domain.dart';
import '../providers/source_provider.dart';

class ProgramsPage extends StatefulWidget {
  final Campus? campus;
  static const String routeName = 'programs_page';
  const ProgramsPage({super.key, required this.campus});

  @override
  State<ProgramsPage> createState() => _ProgramsPageState();
}

class _ProgramsPageState extends State<ProgramsPage> {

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
          enablePullUp: sourceProvider.totalRows > sourceProvider.programs.length,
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
                              subTitle: "santoto_stereo".tr(), nameModule: "programs".tr()),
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
                child: !sourceProvider.isLoading ? sourceProvider.programs.isNotEmpty ? Container(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: GridView.builder(
                    itemCount: sourceProvider.programs.length,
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
                      final program = sourceProvider.programs[index];
                      return ItemProgram(
                        marginRight: 0,
                        onSelect: _onSelectPodcast,
                        program: program,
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
      sourceProvider.programs.clear();
      sourceProvider.getSourcesByCampusService(
          campusId: widget.campus?.id??0,
          showError: (error)=>Utils().showSnackBar(context, message: error,fromError: true),
          filter: value,
          type: StringsConstants.program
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
        type: StringsConstants.program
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
    sourceProvider.programs.clear();
    sourceProvider.getSourcesByCampusService(
        campusId: widget.campus?.id??0,
        showError: (error)=>Utils().showSnackBar(context, message: error,fromError: true),
        type: StringsConstants.program
    );
  }


}
