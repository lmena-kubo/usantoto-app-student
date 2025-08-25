import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:path/path.dart';
import 'package:provider/provider.dart';
import 'package:santoto/config/config.dart';
import 'package:santoto/core/core.dart';
import 'package:santoto/features/feature_home/feature_home.dart';
import 'package:santoto/features/feature_news/new.dart';
import 'package:santoto/features/feature_stereo/presentation/pages/pages.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class InfoSection extends StatefulWidget {
  final List<New> news;
  const InfoSection({super.key, required this.news,});

  @override
  State<InfoSection> createState() => _InfoSectionState();
}

class _InfoSectionState extends State<InfoSection> {
  final ScrollController _scrollController = ScrollController();

  late HomeProvider homeProvider;

  @override
  void initState() {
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
    return Stack(
      children: [
        Container(
          width: double.infinity,
          color: AppColors.gray.withValues(alpha: .2),
          padding: EdgeInsets.symmetric(vertical: 25),
          margin: EdgeInsets.only(bottom: 25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap:()=>context.pushNamed(NewsPage.routeName),
                      child: Container(
                        color: Colors.transparent,
                        child: Text(
                          "info_new_tomas",
                          style: TextStyles.poppins(size: 14,color: AppColors.bluePrimary,fontWeight: AppFonts.semiBold,
                              decoration: TextDecoration.underline,decorationColor: AppColors.bluePrimary),
                        ).tr(),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Icon(
                      Icons.arrow_forward_ios,
                      size: 15,
                      color: AppColors.bluePrimary,
                    )
                  ],
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 168,
                child: ListView.builder(
                    controller: _scrollController,
                    padding: EdgeInsets.only(left: 32),
                    scrollDirection: Axis.horizontal,
                    itemCount: widget.news.length,
                    shrinkWrap: true,
                    itemBuilder: (context,index){
                      return TargetInfo(notice: widget.news[index],
                      onSelect: (notice)=>_onSelect(notice, context),);
                    }),
              ),
              SizedBox(height: 16),
              widget.news.isNotEmpty ? Center(
                child: AnimatedSmoothIndicator(
                  activeIndex: homeProvider.currentPageNews.clamp(0, widget.news.length - 1),//homeProvider.currentPageNews,
                  count: widget.news.length,
                  effect: ExpandingDotsEffect(
                    dotHeight: 8,
                    dotWidth: 8,
                    expansionFactor: 2.5,
                    activeDotColor: AppColors.yellow,
                    dotColor: Colors.grey,
                  ),
                ),
              ) : Container(),
              const SizedBox(height: 8),
            ],
          ),
        ),
        Positioned(
          bottom: 0,
          right: 32,
          child: CustomRoundButton(image: "ic_audio.svg", action: ()=>_goToAudio(context),bgColor: AppColors.blueThird,),
        )
      ],
    );
  }


  _onScroll() {
    double scrollOffset = _scrollController.offset;
    double itemWidth = 205;
    double paddingLeft = 32.0;

    if (itemWidth <= 0) return;

    double rawPage = ((scrollOffset - paddingLeft + itemWidth / 2) / itemWidth)
        .clamp(0, widget.news.length - 1);

    int page = rawPage.round();

    if (page != homeProvider.currentPageNews) {
      homeProvider.currentPageNews = page;
    }
  }


  _onScroll2() {
    double scrollOffset = _scrollController.offset;
    double itemWidth = 205;
    double paddingLeft = 32.0;
    int page = ((scrollOffset - paddingLeft + itemWidth / 2).clamp(0, double.infinity) / itemWidth).round();


    if (page != homeProvider.currentPageNews) {
        homeProvider.currentPageNews = page;
    }
  }

  _onSelect(New notice,BuildContext context){
    context.pushNamed(DetailNewPage.routeName,extra: {
      "new":notice
    });
  }

  _goToAudio(BuildContext context){
    context.pushNamed(StereoPage.routeName);
  }
}
