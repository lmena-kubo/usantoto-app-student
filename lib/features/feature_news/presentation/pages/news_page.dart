import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ionicons/ionicons.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';
import 'package:santoto/config/config.dart';
import 'package:santoto/features/feature_news/domain/domain.dart';
import 'package:santoto/features/feature_news/presentation/presentation.dart';
import 'package:santoto/features/feature_news/presentation/widgets/item_new.dart';

import '../../../../core/core.dart';

class NewsPage extends StatefulWidget {
  static const String routeName = 'news_page';
  const NewsPage({super.key});

  @override
  State<NewsPage> createState() => _NewsPageState();
}

class _NewsPageState extends State<NewsPage> {

  late NewsProvider newsProvider;
  final _refreshController = RefreshController(initialRefresh: false);
  final _searchController = TextEditingController();
  int page = 0;

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_){
      newsProvider.setUserData();
      _clearForRefresh();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    newsProvider = Provider.of<NewsProvider>(context);
    return Scaffold(
      backgroundColor: AppColors.backGround,
      body: SafeArea(top: newsProvider.isCollapsed, child: _body()),
    );
  }

  Widget _body(){
    return Stack(
      children: [
        CustomSliverAppbar(
          expandHeight: 270,
          header: HeaderSimpleBack(title: "${"welcome".tr()},",
            subTitle: newsProvider.userData?.fullname??"",
            nameModule: "news".tr(),
            imageModule: 'ic_news.svg',),
          calculateCollapsed: (isCollapse)=> newsProvider.isCollapsed = isCollapse,
          controllerRefresh: _refreshController,
          onLoading: _onLoadingToRefresh,
          pullRefresh: _pullToRefresh,
          enablePullUp: newsProvider.totalRows > newsProvider.news.length,
          pinned: true,
          title: Padding(
            padding: const EdgeInsets.only(top: 5,bottom: 5),
            child: CustomTextField(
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
          ),
          boxAdapters: [
            SliverToBoxAdapter(
              child: !newsProvider.isLoading ? newsProvider.news.isNotEmpty ? Container(
                padding: EdgeInsets.symmetric(horizontal: 20,vertical: 20),
                child: Column(
                  children: [
                    Visibility(
                      visible: _searchController.text == "",
                      child: Column(
                      children: [
                        ItemRecentNew(newRecent: newsProvider.news.first,onSelect: _selectNew,),
                        const SizedBox(height: 8),
                      ],
                    )),
                    GridView.builder(
                      itemCount:_searchController.text == "" ?  newsProvider.news.length-1 :  newsProvider.news.length,
                      shrinkWrap: true,
                      padding: EdgeInsets.only(bottom: 30),
                      physics: NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                        childAspectRatio: 0.95,
                      ),
                      itemBuilder: (context, index) {
                        final notice = newsProvider.news[_searchController.text == "" ? index+1 : index];
                        return ItemNew(notice: notice,onSelect: _selectNew,);
                      },
                    ),
                  ],
                ),
              ) : SizedBox(
                  height: MediaQuery.of(context).size.height * 0.5,
                  child: EmptyWidget(image: "ic_search_empty.svg", description: "not_results_found".tr())):
              Container(),
            ),
          ],
        ),
        Visibility(
            visible: newsProvider.isLoading,
            child: LoadingProgress())
      ],
    );
  }

  _onSearch(String value){
    if(value.length%3==0 || value.isEmpty){
      page = 0;
      newsProvider.news.clear();
      newsProvider.getNewsService(
          showError:(error)=> Utils().showSnackBar(context, message: error,fromError: true),
          filter: _searchController.text
      );
    }
  }

  _selectNew(New notice){
    context.pushNamed(DetailNewPage.routeName,extra: {
      "new":notice
    });
  }

  void _onLoadingToRefresh() async {
    await Future.delayed(const Duration(milliseconds: 800));
    page++;
    newsProvider.getNewsService(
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
    newsProvider.news.clear();
    _searchController.text = "";
    newsProvider.getNewsService(
      showError:(error)=> Utils().showSnackBar(context, message: error,fromError: true),
    );
  }
}
