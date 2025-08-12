import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:santoto/config/config.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class ItemTour extends StatelessWidget {
  final int indexTour;
  const ItemTour({super.key,required this.indexTour});


  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.only(right: 20,left: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              Text(
                _title(),
                style: TextStyles.poppins(size: 32,color: Colors.white),
              ).tr(),
              Text(
                _title2(),
                style: TextStyles.poppins(size: 40,color: AppColors.yellow,fontWeight: AppFonts.semiBold),
              ).tr(),
              const SizedBox(height: 16),
              Text(
                _desc(),
                maxLines: 3,
                style: TextStyles.poppins(size: 16,color: Colors.white),
              ).tr(),
            ],
          ),
        ),
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Image.asset('assets/png/${_imageTour()}',fit: BoxFit.fill,
          height: _dimensionsByIndex()["height"],width: _dimensionsByIndex()["width"]),
        ),

      ],
    );
  }

  String _imageBottomBlue(){
    switch(indexTour){
      case 0:
        return 'curve_blue_left.svg';
      case 1:
        return 'curve_blue_center.svg';
      case 2:
        return 'curve_blue_left.svg';
      default:
        return "";
    }
  }

  String _imageBottomYellow(){
    switch(indexTour){
      case 0:
        return 'curve_yellow_right.svg';
      case 1:
        return 'curve_yellow_left.svg';
      case 2:
        return 'curve_yellow_right.svg';
      default:
        return "";
    }
  }

  String _title(){
    switch(indexTour){
      case 0:
        return "you_target";
      case 1:
        return "your_notes";
      case 2:
        return "the_new";
      default:
        return"";
    }
  }

  String _title2(){
    switch(indexTour){
      case 0:
        return "the_hand";
      case 1:
        return "the_instant";
      case 2:
        return "here_first";
      default:
        return"";
    }
  }

  String _desc(){
    switch(indexTour){
      case 0:
        return "lorem";
      case 1:
        return "lorem";
      case 2:
        return "lorem";
      default:
        return"";
    }
  }



  String _imageTour(){
    switch(indexTour){
      case 0:
        return 'tour_1.png';
      case 1:
        return 'tour_2.png';
      case 2:
        return 'tour_3.png';
      default:
        return "";
    }
  }

  Map<String,double> _dimensionsByIndex(){
    switch(indexTour){
      case 0:
        return {"width":281,"height":513};
      case 1:
        return {"width":358,"height":511};
      case 2:
        return {"width":357,"height":481};
      default: return {};
    }
  }

}
