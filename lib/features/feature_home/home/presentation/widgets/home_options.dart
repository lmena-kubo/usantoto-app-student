import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:santoto/config/config.dart';
import 'package:santoto/features/feature_directory/presentation/pages/pages.dart';
import 'package:santoto/features/feature_home/feature_home.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../../../core/core.dart';
import '../../../../other_services/campus/campus.dart';
import '../../../../virtual_tours/virtual_tours.dart';

class HomeOptions extends StatefulWidget {
  const HomeOptions({super.key});

  @override
  State<HomeOptions> createState() => _HomeOptionsState();
}

class _HomeOptionsState extends State<HomeOptions> {
  late HomeProvider homeProvider;
  final ScrollController _scrollController = ScrollController();
  int pageCount = 0;
  double totalWidth = 0;

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _calculateNumPages();
    });
    _scrollController.addListener(_onScroll);
    super.initState();
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    homeProvider = context.watch<HomeProvider>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 90,
          child: ListView(
            padding: EdgeInsets.only(left: 28),
            controller: _scrollController,
            scrollDirection: Axis.horizontal,
            children: [
              CustomRoundButton(
                image: "ic_schedule.svg",
                action: () => _goToSchedule(context),
                title: "directory".tr(),
              ),
              CustomRoundButton(image: "ic_library.svg", action: () => _goToCray(context), title: "cray".tr()),
              CustomRoundButton(
                image: "ic_cube.svg",
                action: () => _goToVirtualTrack(context),
                title: "virtual_tracks".tr(),
              ),
              CustomRoundButton(
                image: "ic_persons.svg",
                action: () => _goToMyCampus(context),
                title: "other_services".tr(),
              ),
              CustomRoundButton(image: "ic_calls.svg", action: () => _goToMyCampus(context), title: "calls".tr()),
            ],
          ),
        ),
        SizedBox(height: 16),
        Center(
          child: AnimatedSmoothIndicator(
            activeIndex: homeProvider.currentPageOptions,
            count: pageCount,
            effect: ExpandingDotsEffect(
              dotHeight: 8,
              dotWidth: 8,
              expansionFactor: 2.5,
              activeDotColor: AppColors.yellow,
              dotColor: Colors.grey,
            ),
          ),
        ),
      ],
    );
  }

  _goToSchedule(BuildContext context) {
    context.pushNamed(DirectoryPage.routeName);
  }

  _goToCray(BuildContext context) {}

  _goToVirtualTrack(BuildContext context) {
    context.pushNamed(VirtualToursView.routeName);
  }

  _goToMyCampus(BuildContext context) {
    context.pushNamed(CampusView.routeName);
  }

  _calculateNumPages() {
    double itemWidth = 80.0;
    double itemSpacing = 10.0;
    double itemCount = 5;
    double paddingLeft = 28.0;

    final totalItemsWidth = itemWidth * itemCount;
    final totalSpacingWidth = itemSpacing * (itemCount - 1);
    totalWidth = totalItemsWidth + totalSpacingWidth + paddingLeft;

    final screenWidth = MediaQuery.of(context).size.width;
    pageCount = (totalWidth / screenWidth).ceil();
  }

  void _onScroll() {
    final screenWidth = MediaQuery.of(context).size.width;
    final maxScroll = totalWidth - screenWidth;
    final scrollOffset = _scrollController.offset;

    int page = ((scrollOffset / maxScroll) * (homeProvider.currentPageOptions - 1)).round();

    if (page != homeProvider.currentPageOptions) {
      homeProvider.currentPageOptions = page;
    }
  }
}
