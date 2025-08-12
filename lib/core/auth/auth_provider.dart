
import 'package:flutter/cupertino.dart';

import '../core.dart';


enum AuthStates { logged, outLogged, expireToken, guest }

class AuthProvider with ChangeNotifier{

  AuthStates authStates = AuthStates.outLogged;
  final secureStorage = SecureStorage();
  final prefs = SharePreference();

  logout(){
    secureStorage.deleteUserToken();
    prefs.clearPrefs();
    authStates = AuthStates.outLogged;
  }

  expireToken(){
    secureStorage.deleteUserToken();
    prefs.clearPrefs();
    authStates = AuthStates.expireToken;
  }

  changeState(AuthStates state){
    authStates = state;
    notifyListeners();
  }

}