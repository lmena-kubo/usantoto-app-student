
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

  String get dataUser {
    return _prefs.getString('dataUser') ?? "";
  }

  set dataUser(String value) {
    _prefs.setString('dataUser', value);
  }

}
