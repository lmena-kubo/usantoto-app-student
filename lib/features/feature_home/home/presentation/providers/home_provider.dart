
import 'package:flutter/cupertino.dart';

class HomeProvider with ChangeNotifier{

  List<Map<String,dynamic>> options = [
    {"image":"ic_schedule.svg","title":"directory"},
    {"image":"ic_library.svg","title":"cray"},
    {"image":"ic_cube.svg","title":"virtual_tracks"},
    {"image":"ic_persons.svg","title":"my_campus"},
  ];
}