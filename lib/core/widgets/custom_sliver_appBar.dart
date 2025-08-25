import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';

import '../../config/theme/app_colors.dart';
import 'header_refresh.dart';

class CustomSliverAppbar extends StatelessWidget {
  final double expandHeight;
  final Widget? title;
  final Widget header;
  final List<SliverToBoxAdapter> boxAdapters;
  final Color? bdColor;
  final bool pinned;
  final RefreshController controllerRefresh;
  final VoidCallback? onLoading;
  final VoidCallback? pullRefresh;
  final bool enablePullDown;
  final bool enablePullUp;
  final double? collapsedHeight;
  final Function(bool isCollapse) calculateCollapsed;

  const CustomSliverAppbar({super.key,
    this.expandHeight = 260,
    this.title,
    required this.header, required this.calculateCollapsed, required this.boxAdapters, this.bdColor,
    this.pinned = false, required this.controllerRefresh, this.onLoading,  this.pullRefresh,
    this.enablePullDown = true,  required this.enablePullUp, this.collapsedHeight});

  @override
  Widget build(BuildContext context) {
    return SmartRefresher(
      controller: controllerRefresh,
      onLoading: onLoading,
      onRefresh: pullRefresh,
      enablePullUp: enablePullUp,
      enablePullDown: enablePullDown,
      header: HeaderRefresh(),
      child: CustomScrollView(
        physics: const ClampingScrollPhysics(),
        slivers: [
          SliverAppBar(
              automaticallyImplyLeading: false,
              pinned: pinned,
              collapsedHeight: collapsedHeight ?? 56,
              expandedHeight: expandHeight,
              scrolledUnderElevation: 0,
              backgroundColor:bdColor ?? AppColors.backGround,
              flexibleSpace: LayoutBuilder(
                  builder: (BuildContext context, BoxConstraints constraints) {
                    var top = constraints.biggest.height;
                    bool isCollapsed = top <= kToolbarHeight + MediaQuery.of(context).padding.top;
                    WidgetsBinding.instance.addPostFrameCallback((_){
                      calculateCollapsed(isCollapsed);
                      SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
                          statusBarIconBrightness:isCollapsed ? Brightness.dark :Brightness.light
                      ));
                    });
                    return FlexibleSpaceBar(
                      centerTitle: true,
                      expandedTitleScale: 1,
                      titlePadding: EdgeInsets.symmetric(vertical: 0),
                      title:title != null ? Container(
                        width: double.infinity,
                        color: AppColors.backGround,
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        child: title,
                      ) :null,
                      background: Stack(
                        children: [
                          ClipRRect(
                            borderRadius: const BorderRadius.only(
                              bottomLeft: Radius.circular(30),
                              bottomRight: Radius.circular(30),
                            ),
                            child:  header,
                          ),
                        ],
                      ),
                    );
                  }
              )
          ),
          ...boxAdapters
        ],
      ),
    );
  }
}
