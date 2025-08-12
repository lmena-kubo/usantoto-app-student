import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../../core/core.dart';
import '../../dependency_injection.dart';
import '../log/kubo_logger.dart';
import 'api.dart';

class ApiService {
  static const KuboLogger _logger = KuboLogger('ApiService');
  // maybe not its util use ever the same timeOut
  static const Duration _timeOut = Duration(seconds: 35);

  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: Environment.apiUrl,
      connectTimeout: _timeOut,
      receiveTimeout: _timeOut,
      sendTimeout: _timeOut,
    ),
  );
  static ApiService? _instance;
  static ApiService get instance {
    _instance ??= ApiService._();
    return _instance!;
  }

  final _secureStorage = SecureStorage();

  ApiService._() {
    _dio.interceptors.add(
      PrettyDioLogger(requestHeader: true, requestBody: true),
    );

    _dio.interceptors.add(InterceptorsWrapper(
          onRequest: (options, handler) async {
            final headers = await _getHeaders();
            options.headers.addAll(headers);
          return handler.next(options);
        },
        onResponse: (response, handler) {
          return handler.next(response);
        },
        onError: (DioException e, handler) {

          if (e.response?.statusCode == 401 && e.response?.data['code'] == 120) {
            locator.get<AuthProvider>().expireToken();
            throw UnauthorizedException(
              message: e.response?.data['message'],
              kuboMessage: e.response?.data['message'],
            );
          }

          if (e.response?.data['message'].isNotEmpty ?? false) {
            throw ApiException(
              message: e.response?.data['message'] ?? 'errorServer'.tr(),
              statusCode: e.response?.statusCode,
              kuboCode: e.response?.data['code'] as int?,
              kuboMessage: e.response?.data['message'],
            );
          }
          if (e.type == DioExceptionType.connectionTimeout) {
            //todo: throw 'errorServeTimeOut'.tr();
          }
          if (e.type == DioExceptionType.connectionError) {
            //todo: throw 'errorOfConnection'.tr();
          }

          return handler.next(e);
        },
      ),
    );
  }

  Future<Map<String, dynamic>> _getHeaders() async {
    final String? authToken = await _secureStorage.readAuthToken();
    final String? accessToken = await _secureStorage.readAccessToken();

    _logger.debug('Headers:');
    _logger.debug('Auth Token: $authToken');
    _logger.debug('Access Token: $accessToken');

    return {
      'X-${EnvironmentsConstants.shortName}-Auth-Token': authToken ?? '',
      'X-${EnvironmentsConstants.shortName}-Access-Token': accessToken ?? '',
      //'lang': lang ?? '',
      //'country': country ?? '',
    };
  }

  Future<Response> get(String endpoint, {Map<String, dynamic>? body, Map<String, dynamic>? params}) async {
    try {
      return _dio.get(endpoint, data: body, queryParameters: params);
    } catch (e) {
      _logger.error(e.toString());
      rethrow;
    }
  }

  Future<Response> post(String endpoint, {Object? body, Map<String, dynamic>? params}) {
    try {
      return _dio.post(endpoint, data: body, queryParameters: params);
    } catch (e) {
      _logger.error(e.toString());
      rethrow;
    }
  }

  Future<Response> delete(String endpoint, {Map<String, dynamic>? data, Map<String, dynamic>? params}) {
    try {
      return _dio.delete(endpoint, data: data, queryParameters: params);
    } catch (e) {
      _logger.error(e.toString());
      rethrow;
    }
  }

  Future<Response> patch(String endpoint, {Map<String, dynamic>? data, Map<String, dynamic>? params,
      }) {
    try {
      return _dio.patch(endpoint, data: data, queryParameters: params);
    } catch (e) {
      _logger.error(e.toString());
      rethrow;
    }
  }

  Future<Response> put(String endpoint, {Object? body, Map<String, dynamic>? params}) {
    try {
      return _dio.put(endpoint, data: body, queryParameters: params);
    } catch (e) {
      _logger.error(e.toString());
      rethrow;
    }
  }

  Future<Response> download(String endpoint, {required String savePath, Map<String, dynamic>? params}) {
    try {
      return _dio.download(endpoint, savePath, queryParameters: params);
    } catch (e) {
      _logger.error(e.toString());
      rethrow;
    }
  }

  Future<Response> putMultipart(String endpoint, {FormData? body, Map<String, dynamic>? params}) {

    try {
      return _dio.put(endpoint, data: body, queryParameters: params,
      options:Options(
        contentType: 'multipart/form-data',
      ));

    } catch (e) {
      _logger.error(e.toString());
      rethrow;
    }
  }


}