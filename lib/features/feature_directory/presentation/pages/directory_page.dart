import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:ionicons/ionicons.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';
import 'package:santoto/features/feature_directory/domain/domain.dart';
import 'package:santoto/features/feature_directory/presentation/presentation.dart';
import 'package:santoto/features/feature_home/feature_home.dart';

import '../../../../config/theme/app_colors.dart';
import '../../../../config/theme/text_styles.dart';
import '../../../../core/core.dart';

class DirectoryPage extends StatefulWidget {
  static const String routeName = 'directory_page';
  const DirectoryPage({super.key});

  @override
  State<DirectoryPage> createState() => _DirectoryPageState();
}

class _DirectoryPageState extends State<DirectoryPage> {

  late DirectoryProvider directoryProvider;
  late HomeProvider homeProvider;
  final _refreshController = RefreshController(initialRefresh: false);
  final _searchController = TextEditingController();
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
    directoryProvider = Provider.of<DirectoryProvider>(context);
    homeProvider = Provider.of<HomeProvider>(context);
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
          enablePullUp: directoryProvider.totalRows > directoryProvider.directories.length,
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
                          child:  HeaderSimpleBack(
                              title: "${"welcome".tr()},",
                              subTitle: homeProvider.userData?.fullname??"",
                              nameModule: "directory".tr()),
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
                child: !directoryProvider.isLoading ? directoryProvider.directories.isNotEmpty ? Container(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: ListView.builder(
                      itemCount: directoryProvider.directories.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context,index){
                        final directory = directoryProvider.directories[index];
                        return ItemDirectory(
                          directory: directory,
                        );
                  }),
                ) : SizedBox(
                    height: MediaQuery.of(context).size.height * 0.5,
                    child: EmptyWidget(image: "ic_search_empty.svg", description: "not_results_found".tr())):
                Container(),
              ),
            ],
          ),
        ),
        Visibility(
            visible: directoryProvider.isLoading,
            child: LoadingProgress())
      ],
    );
  }

  _onSearch(String value){
    if(value.length%3==0 || value.isEmpty){
      directoryProvider.directories.clear();
      directoryProvider.getDirectoriesService(
          showError:(error)=> Utils().showSnackBar(context, message: error,fromError: true),
          offset: page,
          filter: _searchController.text
      );
    }
  }

  _onSelectDirectory(Directory podcast){

  }

  void _onLoadingToRefresh() async {
    await Future.delayed(const Duration(milliseconds: 800));
    page++;
    directoryProvider.getDirectoriesService(
      showError:(error)=> Utils().showSnackBar(context, message: error,fromError: true),
      offset: page,
      filter: _searchController.text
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
    directoryProvider.directories.clear();
    directoryProvider.getDirectoriesService(
        showError:(error)=> Utils().showSnackBar(context, message: error,fromError: true),
    );
  }


}
