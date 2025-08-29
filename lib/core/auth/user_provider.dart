import 'package:flutter/foundation.dart';
import '../utils/utils.dart';
import '../../features/feature_onboarding/login/domain/entities/user.dart';

class UserProvider with ChangeNotifier {
  User? _currentUser;
  bool _isLoading = false;

  User? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  
  String get userName => _currentUser?.fullname ?? 'Usuario';
  String get userEmail => _currentUser?.email ?? '';
  String get userRole => _currentUser?.userRole ?? '';

  set isLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  /// Carga los datos del usuario desde el almacenamiento seguro
  Future<void> loadUserData() async {
    isLoading = true;
    try {
      _currentUser = await Utils().getDataUser();
      notifyListeners();
    } catch (e) {
      debugPrint('Error loading user data: $e');
    } finally {
      isLoading = false;
    }
  }

  /// Actualiza los datos del usuario
  void updateUser(User user) {
    _currentUser = user;
    notifyListeners();
  }

  /// Limpia los datos del usuario (para logout)
  void clearUser() {
    _currentUser = null;
    notifyListeners();
  }

  /// Verifica si hay un usuario logueado
  bool get isUserLoggedIn => _currentUser != null;
}