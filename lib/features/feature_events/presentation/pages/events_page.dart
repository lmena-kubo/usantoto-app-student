import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:ionicons/ionicons.dart';
import 'package:provider/provider.dart';
import 'package:santoto/core/core.dart';
import 'package:santoto/features/feature_events/domain/entities/entities.dart';
import 'package:santoto/features/feature_events/presentation/presentation.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';
import '../../../../config/config.dart';

class EventsPage extends StatefulWidget {
  const EventsPage({super.key});

  @override
  State<EventsPage> createState() => _EventsPageState();
}

class _EventsPageState extends State<EventsPage> {

  late EventProvider eventProvider;
  final _searchController = TextEditingController();

  final _refreshController = RefreshController(initialRefresh: false);
  int page = 0;

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_){
      eventProvider.getEventsService(
          showError: (error){}//=>Utils().showSnackBar(context, message: error,fromError: true)
      );
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    eventProvider = Provider.of<EventProvider>(context);
    return Scaffold(
      body: SafeArea(child: _body()),
      backgroundColor: AppColors.backGround,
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
        enablePullUp: eventProvider.totalRows > eventProvider.events.length,
        header: HeaderRefresh(),
        child: CustomScrollView(
            slivers: [
              SliverAppBar(
                floating: false,
                expandedHeight: 240,
                backgroundColor: Colors.transparent,
                flexibleSpace: FlexibleSpaceBar(
                  centerTitle: true,
                  background: Stack(
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.only(
                          bottomLeft: Radius.circular(30),
                          bottomRight: Radius.circular(30),
                        ),
                        child:  _buildHeader(),
                      ),
                    ],
                  ),
                )
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.only(left: 20,right: 20,top: 10),
                  child: Row(
                    children: [
                      SvgPicture.asset("assets/svg/ic_filter.svg",width: 24,height: 24,),
                      const SizedBox(width: 16),
                      Expanded(
                        child: CustomTextField(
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
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: eventProvider.events.isNotEmpty ? ListView.builder(
                    itemCount: eventProvider.events.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.only(bottom: 50,top: 10,left: 20,right: 20),
                    itemBuilder: (context,index){
                      return ItemEvent(
                          onSelect: _onSelectEvent,
                          event:  eventProvider.events[index]
                      );
                    }) : SizedBox(
                    height: MediaQuery.of(context).size.height * 0.4,
                    child: EmptyWidget(image: "ic_search_empty.svg", description: "not_results_found".tr())),
              ),
            ],
          ),
        ),
        Visibility(
            visible: eventProvider.isLoading,
            child: LoadingProgress())
      ],
    );
  }

  _onSearch(String value){
    if(value.length %3 ==0 || value.isEmpty){
      eventProvider.events.clear();
      eventProvider.getEventsService(
        showError: (message){},//=>Utils().showSnackBar(context, message: message,fromError: true),
        filter: value
      );
    }
  }

  _onSelectEvent(Event event){
    context.pushNamed(DetailEventPage.routeName,
    extra: {"event":event});
  }

  Widget _buildHeader(){
    return  Stack(
      children: [
        Container(
          width: double.infinity,
          padding: EdgeInsets.only(left: 32,right: 32,top: 160,bottom: 23),
          decoration: BoxDecoration(
              color: AppColors.bluePrimary,
              borderRadius: BorderRadius.only(bottomRight: Radius.circular(32),
                  bottomLeft: Radius.circular(32))
          ),
          child: Text(
            "find_all_activities",
            style: TextStyles.poppins(size: 16,color: Colors.white),
          ).tr(),
        ),
        HeaderHome(title: "schedule".tr(),subTitle: "app.name".tr(),
          bellColor: Colors.white,),
      ],
    );
  }

  void _onLoadingToRefresh() async {
    await Future.delayed(const Duration(milliseconds: 800));
    page++;
    eventProvider.getEventsService(
        showError: (message){},//=>Utils().showSnackBar(context, message: message,fromError: true),
        offset: page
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
    eventProvider.events.clear();
    eventProvider.getEventsService(
      showError: (message){}//=>Utils().showSnackBar(context, message: message,fromError: true),
    );
  }
}
