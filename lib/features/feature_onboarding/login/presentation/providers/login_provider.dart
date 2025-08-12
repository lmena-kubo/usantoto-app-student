
import 'package:flutter/cupertino.dart';

class LoginProvider with ChangeNotifier {

  bool _isLoading = false;
  String? _typeProfileValue;
  bool _obscureTextPassword = true;


  bool get obscureTextPassword => _obscureTextPassword;

  set obscureTextPassword(bool value) {
    _obscureTextPassword = value;
    notifyListeners();
  }

  bool get isLoading => _isLoading;


  String? get typeProfileValue => _typeProfileValue;

  set typeProfileValue(String? value) {
    _typeProfileValue = value;
    notifyListeners();
  }

  set isLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

}