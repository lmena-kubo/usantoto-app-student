import 'package:animate_do/animate_do.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:ionicons/ionicons.dart';
import 'package:provider/provider.dart';
import 'package:santoto/core/core.dart';
import 'package:santoto/features/feature_events/domain/entities/entities.dart';
import 'package:santoto/features/feature_events/presentation/presentation.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';
import '../../../../config/config.dart';

class EventsPage extends StatefulWidget {
  static const String routeName = 'events_page';
  final bool enableBack;
  const EventsPage({super.key, this.enableBack = false});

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
      eventProvider.events.clear();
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
      body: SafeArea(top:eventProvider.enableTopSafeArea,  child: _body()),
      backgroundColor: AppColors.backGround,
    );
  }


  Widget _body(){
    return Stack(
      children: [
        CustomSliverAppbar(
            expandHeight: getExpandedHeight(),
            controllerRefresh: _refreshController,
            onLoading: _onLoadingToRefresh,
            pullRefresh: _pullToRefresh,
            collapsedHeight: eventProvider.showFilterEvents ? 154 : 68,
            enablePullDown: true,
            enablePullUp: eventProvider.totalRows > eventProvider.events.length,
            pinned: true,
            title:Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: EdgeInsets.only(top:  eventProvider.showFilterEvents ? 5 :10,bottom: 10),
                //  margin: EdgeInsets.only(top:eventProvider.showFilterEvents ? 5:0),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: _openFilter,
                        child: SvgPicture.asset("assets/svg/ic_filter.svg",width: 25,height: 25,),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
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
                    ],
                  ),
                ),
                Visibility(
                  visible: eventProvider.showFilterEvents,
                  child: Container(
                    margin: EdgeInsets.only(top: 10,bottom: 10),
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    width: double.infinity,
                    child: Row(
                      children: [
                        Expanded(
                            child: ItemDate(
                                date: eventProvider.beginDateSelected != null ? Utils().dateFormatPattern(eventProvider.beginDateSelected.toString(), "dd/MM/yyyy")
                                    :null,
                                onSelect: _selectDateBegging,
                                title: "start_date".tr()
                            )),
                        const SizedBox(width: 9),
                        Expanded(
                            child: ItemDate(
                                date: eventProvider.endDateSelected != null ? Utils().dateFormatPattern(eventProvider.endDateSelected.toString(), "dd/MM/yyyy")
                                    :null,
                                onSelect: _selectDateEnd,
                                title: "finish_date".tr()
                            ))
                      ],
                    ),
                  ),
                ),
              ],
            ),
            header: _buildHeader(),
            calculateCollapsed: (isCollapse)=>eventProvider.enableTopSafeArea = isCollapse,
            boxAdapters: [
              SliverToBoxAdapter(
                child: !eventProvider.isLoading ? eventProvider.events.isNotEmpty ? Container(
                  padding: EdgeInsets.symmetric(horizontal: 20,vertical: 10),
                  child: Column(
                    children: [
                      Visibility(
                          visible: _searchController.text == "",
                          child: Column(
                            children: [
                              ItemPrincipalEvent(event: eventProvider.events.first,onSelect: _onSelectEvent,),
                              const SizedBox(height: 8),
                            ],
                          )),
                      GridView.builder(
                        itemCount:_searchController.text == "" ?  eventProvider.events.length-1 :  eventProvider.events.length,
                        shrinkWrap: true,
                        padding: EdgeInsets.only(bottom: 30),
                        physics: NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                          childAspectRatio: 0.8,
                        ),
                        itemBuilder: (context, index) {
                          final event = eventProvider.events[_searchController.text == "" ? index+1 : index];
                          return ItemEvent(event: event,onSelect: _onSelectEvent,);
                        },
                      ),
                    ],
                  ),
                ) : SizedBox(
                    height: MediaQuery.of(context).size.height * 0.5,
                    child: EmptyWidget(image: "ic_search_empty.svg", description: "not_results_found".tr())):
                Container(),
              ),
            ]),
        Visibility(
            visible: eventProvider.isLoading,
            child: LoadingProgress())
      ],
    );
  }

  double getExpandedHeight(){
    if(widget.enableBack){
      return eventProvider.showFilterEvents ? 370 : 280;
    }else{
      return eventProvider.showFilterEvents ? 360 : 270;
    }
  }

  _selectDateBegging(){
    BottomSheetSimple.show(context,
        body: ItemCalendar(onSelect:(dates)=>_onSelectDate(dates),
            //firstDate: eventProvider.beginDateSelected,
            endDate: eventProvider.endDateSelected,
            datesSelected: eventProvider.beginDateSelected != null ? [eventProvider.beginDateSelected!] : []
        ), title: "start_date".tr());
  }

  _selectDateEnd(){
    BottomSheetSimple.show(context,
        body: ItemCalendar(onSelect:(dates)=>_onSelectDate(dates,fromBeginDate: false),
            firstDate: eventProvider.beginDateSelected,
            endDate: eventProvider.endDateSelected,
            datesSelected: eventProvider.endDateSelected != null ? [eventProvider.endDateSelected!] : []
        ), title: "finish_date".tr());
  }

  _onSelectDate(List<DateTime> dates,{bool fromBeginDate = true}){
    if(fromBeginDate){
      eventProvider.beginDateSelected = dates.first;
    }else{
      eventProvider.endDateSelected = dates.first;
    }
    context.pop();
    eventProvider.events.clear();
    eventProvider.getEventsService(
        showError: (message){},
        filter: _searchController.text,
        eventDateFinish: eventProvider.endDateSelected != null ?
        Utils().dateFormatPattern(eventProvider.endDateSelected.toString(), 'yyyy-MM-dd'):"",
        eventDateInit:  eventProvider.beginDateSelected != null ?
        Utils().dateFormatPattern(eventProvider.beginDateSelected.toString(), 'yyyy-MM-dd'):"",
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

  _openFilter(){
    eventProvider.showFilterEvents = !eventProvider.showFilterEvents;
    if(!eventProvider.showFilterEvents && (eventProvider.endDateSelected != null || eventProvider.beginDateSelected !=null)){
      eventProvider.endDateSelected = null;
      eventProvider.beginDateSelected = null;
      eventProvider.events.clear();
      eventProvider.getEventsService(
          offset: page,
          showError: (message){},
          filter: _searchController.text
      );
    }
  }

  _onSelectEvent(Event event){
    context.pushNamed(DetailEventPage.routeName,
    extra: {"event":event});
  }

  Widget _buildHeader(){
    return widget.enableBack ?   HeaderSimpleBack(title: "live_each".tr(),
        subTitle: "santoto_event".tr(), nameModule: "events".tr(),) : Stack(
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
    eventProvider.endDateSelected = null;
    eventProvider.beginDateSelected = null;
    _searchController.text ="";
    eventProvider.events.clear();
    eventProvider.getEventsService(
      showError: (message){}//=>Utils().showSnackBar(context, message: message,fromError: true),
    );
  }
}
