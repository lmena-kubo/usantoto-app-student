
import 'package:flutter/cupertino.dart';

import '../../domain/domain.dart';

class StereoProvider with ChangeNotifier {

  bool _isLoading = false;
  List<Podcast> _podcasts = [];
  List<Program> _programs = [];


  List<Program> get programs => _programs;

  set programs(List<Program> value) {
    _programs = value;
  }

  List<Podcast> get podcasts => _podcasts;

  set podcasts(List<Podcast> value) {
    _podcasts = value;
    notifyListeners();
  }

  bool get isLoading => _isLoading;

  set isLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}