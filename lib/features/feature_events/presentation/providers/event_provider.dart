

import 'package:flutter/cupertino.dart';

class EventProvider with ChangeNotifier {

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  set isLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}