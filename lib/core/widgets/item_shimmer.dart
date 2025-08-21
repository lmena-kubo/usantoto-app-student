import 'package:fade_shimmer/fade_shimmer.dart';
import 'package:flutter/material.dart';


enum TypeShimmer { list, grid, onlyItem}

class ItemShimmer extends StatelessWidget {
  final TypeShimmer type;
  const ItemShimmer({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    return _shimmerByType();
  }


  Widget _shimmerByType(){
    switch(type){
      case TypeShimmer.list:
        return _listShimmer();
      case TypeShimmer.grid:
        return _gridShimmer();
      case TypeShimmer.onlyItem:
        return _itemShimmer();
    }
  }

  Widget _gridShimmer(){
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: GridView.builder(
        itemCount: 6,
        shrinkWrap: true,
        padding: EdgeInsets.only(bottom: 30),
        physics: NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 0.9,
        ),
        itemBuilder: (context, index) {
          return _itemShimmer();
        },
      ),
    );
  }

  Widget _listShimmer(){
    return SizedBox(
      width: double.infinity,
      height: 190,
      child: ListView.builder(
          itemCount: 6,
          shrinkWrap: true,
          itemBuilder: (context,index){
            return _itemShimmer();
          }),
    );
  }

  Widget _itemShimmer(){
    return  Container(
      margin: EdgeInsets.only(right: 13),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
      ),
      child: FadeShimmer(
        height: 8,
        width: 150,
        radius: 4,
        fadeTheme: FadeTheme.light,
      ),
    );
  }
}
