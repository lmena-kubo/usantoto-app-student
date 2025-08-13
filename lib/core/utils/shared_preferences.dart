
import 'package:shared_preferences/shared_preferences.dart';

class SharePreference {
  static final SharePreference _instance = SharePreference._internal();

  factory SharePreference() {
    return _instance;
  }

  SharePreference._internal();

  late SharedPreferences _prefs;

  initPrefs() async {
    _prefs = await SharedPreferences.getInstance();
  }

  clearPrefs() async {
    await _prefs.clear();
  }

  String get pushToken {
    return _prefs.getString('pushToken') ?? "";
  }

  set pushToken(String value) {
    _prefs.setString('pushToken', value);
  }

  bool get showTour {
    return _prefs.getBool('showTour') ?? true;
  }

  set showTour(bool value) {
    _prefs.setBool('showTour', value);
  }

}
