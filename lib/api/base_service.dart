import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart' as Get;
import 'package:ir_mobile_app/api/print_api_name_and_response.dart';
import 'package:ir_mobile_app/api/show_app_message.dart';
import '../api/api_url.dart';
import '../shared_preferences/preference_key.dart';
import '../shared_preferences/preference_manager.dart';
import '../view/on_boarding/login_screen.dart';

class BaseService {
  // Obtain Dio instance with standard configurations and interceptors
  Dio getDio() {
    final dio = Dio();
    dio.options = BaseOptions(
      baseUrl: ApiUrl.baseUrl,
      headers: {
        "Content-Type": "application/json",
        if (PreferencesManager.getString(PreferenceKey.accessToken).isNotEmpty)
          "Authorization":
              "Bearer ${PreferencesManager.getString(PreferenceKey.accessToken)}",
      },
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
    );

    dio.interceptors.add(LogInterceptor(
      request: true,
      requestBody: true,
      responseBody: true,
      error: true,
      logPrint: (object) {
        if (kDebugMode) print(object.toString());
      },
    ));
    return dio;
  }

  Future<Response> get(String url,
      {Map<String, dynamic>? queryParameters,
      bool isShowMessage = true}) async {
    final dio = getDio();
    try {
      final response = await dio.get(url, queryParameters: queryParameters);
      return response;
    } on DioException catch (ex) {
      return _handleError(ex, url, isShowMessage);
    }
  }

  Future<Response> post(String url,
      {dynamic data, bool isShowMessage = true}) async {
    final dio = getDio();
    try {
      final response = await dio.post(url, data: data);
      _showSuccessMessage(response, isShowMessage);
      return response;
    } on DioException catch (ex) {
      return _handleError(ex, url, isShowMessage);
    }
  }

  Future<Response> put(String url,
      {dynamic data, bool isShowMessage = true}) async {
    final dio = getDio();
    try {
      final response = await dio.put(url, data: data);
      _showSuccessMessage(response, isShowMessage);
      return response;
    } on DioException catch (ex) {
      return _handleError(ex, url, isShowMessage);
    }
  }

  Future<Response> delete(String url,
      {dynamic data, bool isShowMessage = true}) async {
    final dio = getDio();
    try {
      final response = await dio.delete(url, data: data);
      _showSuccessMessage(response, isShowMessage);
      return response;
    } on DioException catch (ex) {
      return _handleError(ex, url, isShowMessage);
    }
  }

  void _showSuccessMessage(Response response, bool isShowMessage) {
    if (response.statusCode == 200 && isShowMessage) {
      ShowAppMessage.showMessage(
        response.data['message'].toString(),
        response.data['status'],
        snackBarType: SnackBarType.success,
      );
    }
  }

  Response _handleError(DioException ex, String url, bool isShowMessage) {
    if (kDebugMode) {
      print("ex.response ===> ${ex.response}");
    }
    if (ex.response?.statusCode == 401) {
      PreferencesManager.clearAt(PreferenceKey.loginModel);
      Get.Get.offAllNamed(LoginScreen.route);
    }
    if (ex.response != null) {
      PrintAPINameAndResponse.printAPIErrorResponse(
          apiUrl: url, response: ex.response!);
      if (isShowMessage) {
        ShowAppMessage.showMessage(
          ex.response?.data['exceptionMessage'] ?? 'Error occurred',
          ex.response?.data['status'],
          snackBarType: SnackBarType.error,
        );
      }
      return ex.response!;
    } else {
      if (kDebugMode) {
        String errorMessage = DioExceptionHandler.handleError(ex);
        print('API Request Error: $errorMessage');
      }
      throw Exception("Failed API request: $ex");
    }
  }
}

class DioExceptionHandler {
  static String handleError(dynamic error) {
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.cancel:
          return 'Request was canceled';
        case DioExceptionType.connectionTimeout:
          return 'Connection timeout';
        case DioExceptionType.receiveTimeout:
          return 'Receive timeout';
        case DioExceptionType.sendTimeout:
          return 'Send timeout';
        case DioExceptionType.badResponse:
          return _handleResponseError(error.response?.statusCode);
        case DioExceptionType.badCertificate:
          return 'Bad certificate error';
        case DioExceptionType.connectionError:
          return 'Connection error occurred';
        case DioExceptionType.unknown:
          return 'Unknown error occurred';
      }
    }
    return 'Unexpected error occurred';
  }

  static String _handleResponseError(int? statusCode) {
    switch (statusCode) {
      case 400:
        return 'Bad request';
      case 401:
        return 'Unauthorized';
      case 403:
        return 'Forbidden';
      case 404:
        return 'Not found';
      case 500:
        return 'Internal server error';
      default:
        return 'Received invalid status code: $statusCode';
    }
  }
}
