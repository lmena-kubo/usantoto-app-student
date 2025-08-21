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

  final _refreshController = RefreshController(initialRefresh: false);
  final _searchController = TextEditingController();
  int page = 0;

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_){
      directoryProvider.setUserData();
      _clearForRefresh();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    directoryProvider = Provider.of<DirectoryProvider>(context);
    return Scaffold(
      body: SafeArea(top: directoryProvider.isCollapsed, child: _body()),
      backgroundColor: AppColors.backGround,
    );
  }

  Widget _body(){
    return Stack(
      children: [
        CustomSliverAppbar(
          expandHeight: 270,
          header: HeaderSimpleBack(title: "${"welcome".tr()},", subTitle: directoryProvider.user?.fullname??"",
              nameModule: "directory".tr(),imageModule: 'ic_directory.svg',),
          calculateCollapsed: (isCollapse)=> directoryProvider.isCollapsed = isCollapse,
          controllerRefresh: _refreshController,
          onLoading: _onLoadingToRefresh,
          pullRefresh: _pullToRefresh,
          enablePullUp: directoryProvider.totalRows > directoryProvider.directories.length,
          pinned: true,
          title: CustomTextField(
            borderColor: AppColors.blueThird,
            borderFocusColor: AppColors.blueThird,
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
          boxAdapters: [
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
