
import 'package:flutter/cupertino.dart';

class MainProvider with ChangeNotifier {

  int _index = 2;
  bool _homeSelected = true;


  bool get homeSelected => _homeSelected;

  set homeSelected(bool value) {
    _homeSelected = value;
    notifyListeners();
  }

  int get index => _index;

  set index(int value) {
    _index = value;
    notifyListeners();
  }
}