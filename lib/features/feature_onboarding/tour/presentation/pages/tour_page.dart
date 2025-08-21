import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:santoto/config/config.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:santoto/core/core.dart';
import 'package:santoto/features/feature_onboarding/feature_onboarding.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class TourPage extends StatefulWidget {
  static const String routeName = 'tour';
  const TourPage({super.key});

  @override
  State<TourPage> createState() => _TourPageState();
}

class _TourPageState extends State<TourPage> {

  late TourProvider tourProvider;
  final CarouselSliderController _controller = CarouselSliderController();
  final _prefs = SharePreference();

  @override
  void initState() {
   WidgetsBinding.instance.addPostFrameCallback((_){
     FocusScope.of(context).unfocus();
   });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    tourProvider = Provider.of<TourProvider>(context);
    return Scaffold(
      backgroundColor: AppColors.blueSecondary,
      body: SafeArea(child: _body())
    );
  }

  Widget _body(){
    return Stack(
      children: [
        Align(
          alignment: Alignment.topRight,
          child: Container(
            margin: EdgeInsets.only(right: 32,top: 5),
            padding: EdgeInsets.all(5),
            child: GestureDetector(
              onTap: _goLogin,
              child: Text(
                "skip",
                style: TextStyles.poppins(size: 14,
                    color: Colors.white,
                    decoration: TextDecoration.underline,decorationColor: Colors.white),
              ).tr(),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 30),
          child: Column(
            children: [
              Expanded(
                child: CarouselSlider(
                    items: [0,1,2].map(
                            (index)=> ItemTour(indexTour: index)).toList(),
                    carouselController: _controller,
                    options: CarouselOptions(
                      height: MediaQuery.of(context).size.height-70,
                      initialPage: 0,
                      onPageChanged: (index,_)=> tourProvider.indexTour = index,
                      viewportFraction: 1,
                      enlargeCenterPage: true,
                      enableInfiniteScroll: false,
                      aspectRatio: 1),
                ),
              )
            ],
          ),
        ),
        Positioned(
          bottom: 25,
          left: 32,
          child: AnimatedSmoothIndicator(
            activeIndex: tourProvider.indexTour,
            count: 3,
            effect: ExpandingDotsEffect(
              dotHeight: 8,
              dotWidth: 8,
              expansionFactor: 3,
              activeDotColor: AppColors.yellow,
              dotColor: Colors.grey,
            ),
          ) ,
        ),
        Align(
          alignment: Alignment.centerRight,
          child: NextTour(next:_nextTour)
        )
      ],
    );
  }

  _nextTour(){
    if(tourProvider.indexTour < 2){
      _controller.nextPage();
    }else if(tourProvider.indexTour == 2){
      _prefs.showTour = false;
      _goLogin();
    }
  }

 _goLogin(){
   _prefs.showTour = false;
    context.goNamed(LoginPage.routeName);
 }

}
