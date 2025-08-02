import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ir_mobile_app/shared_preferences/preference_key.dart';
import 'package:ir_mobile_app/shared_preferences/preference_manager.dart';
import 'package:ir_mobile_app/view/dashboard/dashboard_screen.dart';
import '../api/api_services/auth_services.dart';
import '../api/show_app_message.dart';
import '../component_library/colors/app_colors.dart';
import '../view/home/home_screen.dart';
import '../view/on_boarding/login_screen.dart';

class AuthController extends GetxController{
  RxBool isPasswordObscured = true.obs;
  RxBool rememberMe = false.obs; // Track the checkbox value
  RxBool isLoading = false.obs; // Track loading state

  /// Function to toggle the password visibility
  void togglePasswordVisibility() {
    isPasswordObscured.value = !isPasswordObscured.value;
  }
  /// Function to toggle the 'remember me' checkbox
  Future<void> toggleRememberMe(bool value) async {
    rememberMe.value = value;
    await PreferencesManager.setBool(PreferenceKey.isRememberMe, value);
  }
/// Function to handle user login
  Future<void> userLogIn({
    String? emailId,
    String? password,
    required BuildContext context,
  }) async {
    isLoading.value = true; // Show loading indicator
    final bodyData = {
      "email": emailId,
      "password": password,
    };
    /// Send login request
    final response = await AuthServices.userLogin(bodyData);
    // Hide loading indicator after API call
    if (response != null) {
      if (response.success == true) {
        // Store token securely
        await PreferencesManager.setString(
            PreferenceKey.accessToken, response.token!.original!.accessToken!);
        // Success case: Store login data locally (if 'Remember Me' is checked)
        isLoading.value = false;
        await PreferencesManager.storeLoginData(
          PreferenceKey.loginModel,
          response,
        );
        if (rememberMe.value) {
          await PreferencesManager.setString(PreferenceKey.email, emailId!);
          await PreferencesManager.setString(PreferenceKey.password, password!);
        }
        // Display success message
        ShowAppMessage.showMessage(
          "User Login successfully!",
          true,
          snackBarType: SnackBarType.success,
        );
        // Navigate to the dashboard screen
        Navigator.pushReplacementNamed(context, HomeScreen.route);
      } else if (response.success == false) {
        // Error case: Handle failed response (success = false)
        isLoading.value = false;
        ShowAppMessage.showMessage(
          "Something went wrong. Please try again.",
          true,
          snackBarType: SnackBarType.error,
        );
      }
    }
  }
  RxBool isregistrationPasswordObscured = true.obs;
  RxBool isConfirmPasswordObscured = true.obs;
// Function to toggle the password visibility
  void createtogglePasswordVisibility() {
    isregistrationPasswordObscured.value = !isregistrationPasswordObscured.value;
  }
  // Function to toggle the confirmPassword visibility
  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordObscured.value = !isConfirmPasswordObscured.value;
  }
  /// Function to handle user registration
  Future<void> userRegistration({
    String? name,
    String? emailId,
    String? password,
    context,
  }) async {
    isLoading.value = true; // Show loading indicator
    final bodyData = {
      "name": name,
      "email": emailId,
      "password": password,
    };
    final response = await AuthServices.userRegistration(bodyData);
    print("object---------${response}");
    if (response != null) {
      if (response.success == true) {
        // Success case: Store login data locally (if 'Remember Me' is checked)
        isLoading.value = false;
        ShowAppMessage.showMessage(
          "Created account successfully!",
          true,
          snackBarType: SnackBarType.success,
        );
        // Navigate to the login screen
        Navigator.pushReplacementNamed(context, LoginScreen.route);
      } else {
        isLoading.value = false;
        // Show error message
        ShowAppMessage.showMessage(
          "An unknown error occurred. Please try again",
          true,
          snackBarType: SnackBarType.error,
        );
      }
    } else {
      // Handle null response case (optional)
      Get.snackbar(snackPosition: SnackPosition.TOP,
        "Error",
        "No response received. Please check your internet connection and try again.",
      );
    }
  }
/// Function to handle user logout
  Future<void> userLogOut({
    required BuildContext context,
    token,
  }) async {
    final bodyData = {
      "token": token,
    };
    try {
      // Show loading indicator
      Get.dialog(
        const Center(child: CircularProgressIndicator()),
        barrierDismissible: false,
      );
      // Send logout request
      final response = await AuthServices.logOut(bodyData);
      // Hide loading indicator
      Get.back();

      // Check API response
      if (response != null && response.success == true) {
        PreferencesManager.clearAt(PreferenceKey.loginModel); // Clear all stored data
        isLoading.value = false;
        // Show success message
        ShowAppMessage.showMessage(
          "Logged out successfully",
          true,
          snackBarType: SnackBarType.success,
        );
        // Navigate to login screen
        Get.offAllNamed(LoginScreen.route);
      } else {
        // Show error message
        ShowAppMessage.showMessage(
          "An unknown error occurred",
          true,
          snackBarType: SnackBarType.error,
        );
      }
    } catch (e) {
      // Handle exceptions (e.g., network errors)
      Get.back(); // Hide loading indicator if an exception occurs
      _showSnackBar("Error", "An error occurred. Please try again.", AppColors.red);
    }
  }
  // Helper function to display a snackbar
  void _showSnackBar(String title, String message, Color backgroundColor) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.TOP,
      backgroundColor: backgroundColor,
      colorText: AppColors.white,
      duration: const Duration(seconds: 3),
    );
  }
}
