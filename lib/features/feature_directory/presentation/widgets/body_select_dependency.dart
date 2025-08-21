
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';
import 'package:santoto/core/core.dart';
import 'package:santoto/features/feature_directory/directory.dart';

import '../../../../config/theme/theme.dart';


class SelectDependencyBody extends StatefulWidget {
  final Dependency? dependencyDSelected;
  final Function(Dependency dependency) onSelect;
  const SelectDependencyBody({super.key, this.dependencyDSelected, required this.onSelect});

  @override
  State<SelectDependencyBody> createState() => _SelectDependencyBodyState();
}

class _SelectDependencyBodyState extends State<SelectDependencyBody> {

  final _searchController = TextEditingController();
  final _refreshController = RefreshController(initialRefresh: false);
  int page = 0;

  late DirectoryProvider directoryProvider;

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_){
      _clearForRefresh();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    directoryProvider = context.watch<DirectoryProvider>();
    return ConstrainedBox(
      constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * .55
      ),
      child: Stack(
        children: [
          Column(
            children: [
              Expanded(
                child: SmartRefresher(
                  controller: _refreshController,
                  //onLoading: _onLoadingToRefresh,
                  onRefresh: _pullToRefresh,
                  enablePullDown: true,
                  enablePullUp: false,//directoryProvider.totalRows > directoryProvider.dependencies.length,
                  header: HeaderRefresh(),
                  child: directoryProvider.dependencies.isEmpty && !directoryProvider.isLoading ?
                  EmptyWidget(image: "ic_search_empty.svg", description: "not_results_found".tr()) :
                  ListView.builder(
                      itemCount: directoryProvider.dependencies.length,
                      shrinkWrap: true,
                      itemBuilder: (context,index){
                        Dependency dependency = directoryProvider.dependencies[index];
                        return GestureDetector(
                          onTap: ()=>_select(dependency),
                          child: ItemListSelect(
                              name: Utils().upperFirstCase(dependency.name),
                              isSelect: dependency.id == widget.dependencyDSelected?.id),
                        );
                      }),
                ),
              )
            ],
          ),
          Visibility(
            visible: directoryProvider.isLoading,
            child: Center(
              child: CircularProgressIndicator(
                color: AppColors.bluePrimary,
              ),
            ),
          )
        ],
      ),
    );
  }

  _select(Dependency dependency){
    widget.onSelect(dependency);
    context.pop();
  }

  void _onLoadingToRefresh() async {
    await Future.delayed(const Duration(milliseconds: 800));
    page++;
    /*systemProvider.getCitiesService(showError: (error)=> {},offset: page,
        filter: _searchController.text,department: widget.stateModelSelected?.id??0);*/
    _refreshController.loadComplete();
  }

  void _pullToRefresh() async {
    await Future.delayed(const Duration(milliseconds: 800));
    _clearForRefresh();
    _refreshController.refreshCompleted();
  }

  void _clearForRefresh() {
    page = 0;
    directoryProvider.dependencies.clear();
    directoryProvider.getDependenciesService(showError: (error)=> Utils().showSnackBar(context, message: error,fromError: true));
  }

  _onChangeSearch(String value){
    if(value.length%3 == 0){
      page = 0;
      directoryProvider.dependencies.clear();
      directoryProvider.getDependenciesService(showError: (error)=> Utils().showSnackBar(context, message: error,fromError: true));
    }else if(value.isEmpty){
      _clearForRefresh();
    }
  }
}
