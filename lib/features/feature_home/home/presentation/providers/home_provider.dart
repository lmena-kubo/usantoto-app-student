
import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:santoto/core/core.dart';
import 'package:santoto/features/feature_onboarding/login/data/mappers/mappers.dart';
import 'package:santoto/features/feature_onboarding/login/domain/entities/entities.dart';

class HomeProvider with ChangeNotifier{

  User? _userData;
  final secureStorage = SecureStorage();


  User? get userData => _userData;

  set userData(User? value) {
    _userData = value;
    notifyListeners();
  }

  List<Map<String,dynamic>> options = [
    {"image":"ic_schedule.svg","title":"directory"},
    {"image":"ic_library.svg","title":"cray"},
    {"image":"ic_cube.svg","title":"virtual_tracks"},
    {"image":"ic_persons.svg","title":"my_campus"},
  ];

  setUserData()async {
    String dataUser = await secureStorage.readDataUser();
    if(dataUser != ""){
      final json = jsonDecode(dataUser);
      userData = UserMapper.userJsonToEntity(json);
    }
  }
}