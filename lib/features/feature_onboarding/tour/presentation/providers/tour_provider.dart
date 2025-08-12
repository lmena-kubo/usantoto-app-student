
import 'package:flutter/cupertino.dart';

class TourProvider with ChangeNotifier {

  int _indexTour = 0;

  int get indexTour => _indexTour;

  set indexTour(int value) {
    _indexTour = value;
    notifyListeners();
  }


}