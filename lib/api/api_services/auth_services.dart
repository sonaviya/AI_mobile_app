import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:ir_mobile_app/api/base_service.dart';
import 'package:ir_mobile_app/models/auth/logout_model.dart';
import '../../models/auth/login_model.dart';
import '../../models/auth/registration_model.dart';
import '../api_url.dart';
import '../print_api_name_and_response.dart';

class AuthServices {
  ///LOGIN API
  static Future<Loginmodel?> userLogin(var bodyData) async {
    try {
      final response = await BaseService()
          .post(ApiUrl.loginApi, data: bodyData, isShowMessage: false);

      PrintAPINameAndResponse.printAPINameResponse(
        apiName: "User Login",
        apiUrl: ApiUrl.loginApi,
        response: response,
      );

      if (response.statusCode == 200) {
        return Loginmodel.fromJson(response.data);
      } else {
        return Loginmodel.fromJson(response.data);
      }
    } on DioException catch (e) {
      if (kDebugMode) {
        print("error code${e.response?.statusCode}");
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  /// REGISTER API
  static Future<RegistrationModel?> userRegistration(var bodyData) async {
    try {
      final response = await BaseService()
          .post(ApiUrl.registerApi, data: bodyData, isShowMessage: false);

      PrintAPINameAndResponse.printAPINameResponse(
        apiName: "User Registration ",
        apiUrl: ApiUrl.registerApi,
        response: response,
      );

      if (response.statusCode == 200) {
        return RegistrationModel.fromJson(response.data);
      } else {
        return RegistrationModel.fromJson(response.data);
      }
    } on DioException catch (e) {
      if (kDebugMode) {
        print("error code${e.response?.statusCode}");
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  /// LOGOUT API
  static Future<LogoutModel?> logOut(Map<String, dynamic> bodyData) async {
    try {
      // Make the POST request using BaseService
      final response = await BaseService().post(
        ApiUrl.logoutApi,
        data: bodyData,
        isShowMessage: false,
      );

      // Print API details for debugging
      PrintAPINameAndResponse.printAPINameResponse(
        apiName: "User Logout",
        apiUrl: ApiUrl.logoutApi,
        response: response,
      );

      // Check if the response is successful
      if (response.statusCode == 200) {
        return LogoutModel.fromJson(response.data);
      } else {
        // Handle specific error codes if needed
        return LogoutModel.fromJson(response.data);
      }
    } on DioException catch (e) {
      // Log the DioException for debugging purposes
      debugPrint("DioException occurred: ${e.message}");
      return null; // Return null for failed requests
    } catch (e) {
      // Log any other exceptions
      debugPrint("Unexpected error: $e");
      return null; // Return null for unexpected errors
    }
  }
}
