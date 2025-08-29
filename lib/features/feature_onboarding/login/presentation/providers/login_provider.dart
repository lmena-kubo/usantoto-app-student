import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:santoto/features/feature_onboarding/feature_onboarding.dart';
import 'package:santoto/features/feature_onboarding/login/domain/use_cases/use_case_get_roles.dart';
import 'package:santoto/core/auth/user_provider.dart';
import '../../../../../dependency_injection.dart';

import '../../../../../config/api/api_exeption.dart';
import '../../../../../core/core.dart';

class LoginProvider with ChangeNotifier {
  UseCaseGenerateAccessToken useCaseGenerateAccessToken;
  UseCaseLogin useCaseLogin;
  UseCaseGetRoles useCaseGetRoles;

  LoginProvider({required this.useCaseGenerateAccessToken, required this.useCaseLogin, required this.useCaseGetRoles});

  bool _isLoading = false;
  String? _typeProfileValue;
  bool _obscureTextPassword = true;
  List<String> _roles = [];

  List<String> get roles => _roles;

  set roles(List<String> value) {
    _roles = value;
    notifyListeners();
  }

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

  Future<void> loginService({
    required Function(String message) showError,
    required Function(String message) after,
    required ParamsLogin params,
  }) async {
    isLoading = true;
    try {
      String message = await useCaseLogin(params);
      // Actualizar el UserProvider con los datos del usuario
      await locator<UserProvider>().loadUserData();
      after(message);
    } on DioException catch (e) {
      if (e.error is ApiException) {
        final apiError = e.error as ApiException;
        showError(apiError.message);
      }
    } catch (e) {
      debugPrint("error in app $e");
      showError(e.toString());
    } finally {
      isLoading = false;
    }
  }

  Future<void> generateAccessTokenService({
    required Function(String message) showError,
    required Function after,
  }) async {
    isLoading = true;
    try {
      await useCaseGenerateAccessToken(NoParams());
      after();
    } on DioException catch (e) {
      if (e.error is ApiException) {
        final apiError = e.error as ApiException;
        showError(apiError.message);
      }
    } catch (e) {
      debugPrint("error in app $e");
      showError(e.toString());
    } finally {
      isLoading = false;
    }
  }

  Future<void> getRolesService({required Function(String message) showError}) async {
    isLoading = true;
    try {
      roles = await useCaseGetRoles(NoParams());
    } on DioException catch (e) {
      if (e.error is ApiException) {
        final apiError = e.error as ApiException;
        showError(apiError.message);
      }
    } catch (e) {
      debugPrint("error in app $e");
      showError(e.toString());
    } finally {
      isLoading = false;
    }
  }

  Map<String, dynamic> validateFields(ParamsLogin params) {
    String? errorEmail = CommonValidators.email(params.email);
    String? errorPassword = CommonValidators.validatesPassword(params.password);
    if (params.userRole == "") {
      return {"success": false, "message": "select_type_profile".tr()};
    } else if (errorEmail != null) {
      return {"success": false, "message": errorEmail};
    } else if (errorPassword != null) {
      return {"success": false, "message": errorPassword};
    }

    return {"success": true};
  }
}
