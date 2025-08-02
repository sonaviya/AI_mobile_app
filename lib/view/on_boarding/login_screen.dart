import 'dart:io';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/strings/app_string_meet.dart';
import 'package:ir_mobile_app/component_library/utils/constants/constants.dart';
import 'package:ir_mobile_app/controller/auth_controller.dart';
import 'package:ir_mobile_app/view/on_boarding/create_account_screen.dart';
import 'package:ir_mobile_app/view/on_boarding/widgets/custom_button.dart';
import '../../shared_preferences/preference_key.dart';
import '../../shared_preferences/preference_manager.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  static String route = "LoginScreen";

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final authController = Get.put(AuthController());
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  bool isObscured = true;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    emailController.text = PreferencesManager.getString(PreferenceKey.email);
    passwordController.text =
        PreferencesManager.getString(PreferenceKey.password);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColors.themeColor,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  AppStringsMeet.loginTxt,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColors.primaryColor,
                    fontSize: 30,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 40),

                // Sign In Text
                const Text(
                  AppStringsMeet.welcomeTxt,
                  style: TextStyle(
                    color: Color(0xFF000102),
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                Form(
                  key: formKey,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  child: Column(
                    children: [
                      _buildCustomTextField(
                        controller: emailController,
                        validator: (p0) {
                          if (p0 == null || p0.isEmpty) {
                            return AppStringsMeet.enterEmailTxt;
                          } else if (!RegExp(
                                  r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$')
                              .hasMatch(p0)) {
                            return AppStringsMeet.enterValidEmailTxt;
                          }
                          return null;
                        },
                        labelText: AppStringsMeet.userNameTxt,
                        hintText: AppStringsMeet.emailTxt,
                        icon: Icons.person,
                      ),
                      const SizedBox(height: 16),
                      Obx(
                        () => _buildCustomTextField(
                          obscureText: authController.isPasswordObscured.value,
                          suffixIcon: IconButton(
                            onPressed: () {
                              authController.togglePasswordVisibility();
                            },
                            icon: Icon(
                              authController.isPasswordObscured.value
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                            ),
                          ),
                          controller: passwordController,
                          validator: (value) {
                            if (value!.isEmpty) {
                              return AppStringsMeet.enterPassTxt;
                            }
                            return null;
                          },
                          labelText: AppStringsMeet.passwordTxt,
                          hintText: AppStringsMeet.passwordTxt,
                          icon: Icons.visibility,
                          isPassword: true,
                        ),
                      ),
                    ],
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Obx(
                          () => Checkbox(
                            value: authController.rememberMe.value,
                            onChanged: (value) {
                              authController.toggleRememberMe(value!);
                            },
                            checkColor: Colors.white,
                            fillColor:
                                WidgetStateProperty.all(AppColors.primaryColor),
                            activeColor: AppColors.yellow,
                          ),
                        ),
                        Text(AppStringsMeet.rememberTxt,
                            style: TextStyle(color: AppColors.black)),
                      ],
                    ),
                    TextButton(
                      onPressed: () {},
                      child: Text(AppStringsMeet.forgotPassTxt,
                          style: TextStyle(color: AppColors.black)),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Obx(
                  () => CustomButton(
                    isLoading: authController.isLoading.value,
                    text: AppStringsMeet.logInBtnTxt,
                    emailId: emailController.text,
                    password: passwordController.text,
                    onPressed: ()  {
                      if (formKey.currentState!.validate()) {
                        authController.userLogIn(
                          emailId: emailController.text,
                          password: passwordController.text,
                          context: context,
                        );
                      }
                    }, // Pass loading state
                  ),
                ),
                const SizedBox(height: 20),
                // Create Account
                RichText(
                    text: TextSpan(
                  text: AppStringsMeet.dontHaveTxt,
                  style: TextStyle(color: AppColors.primaryColor),
                  children: [
                    TextSpan(
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          Navigator.pushReplacementNamed(
                              context, CreateAccountScreen.route);
                        },
                      text: AppStringsMeet.createAccTxt,
                      style: TextStyle(
                          color: AppColors.primaryColor,
                          fontWeight: FontWeight.w800,
                          decoration: TextDecoration.underline),
                    ),
                  ],
                )),
                const SizedBox(height: 20),
                // Or Divider
                const Row(
                  children: [
                    Expanded(
                      child: Divider(color: Color(0xECEBEB99)),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8.0),
                      child: Text(AppStringsMeet.continueWithTxt,
                        style: TextStyle(color: Colors.black),
                      ),
                    ),
                    Expanded(
                      child: Divider(color: Color(0xECEBEB99)),
                    ),
                  ],
                ),
                hBox(20.h),
                // Social Sign In Buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      height: 38.h,
                      width: 44.w,
                      padding: EdgeInsets.all(6.w),
                      decoration: BoxDecoration(
                        color: AppColors.textFieldBGColor.withOpacity(.5),
                        border:
                            Border.all(color: AppColors.black.withOpacity(.05)),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Image.asset(Images.fbLogoPNG),
                    ),
                    wBox(24.w),
                    if (Platform.isAndroid)
                    Container(
                      height: 38.h,
                      width: 44.w,
                      padding: EdgeInsets.all(6.w),
                      decoration: BoxDecoration(
                        color: AppColors.textFieldBGColor.withOpacity(.35),
                        border:
                            Border.all(color: AppColors.black.withOpacity(.05)),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Image.asset(Images.googleLogoPNG),
                    ),
                    // wBox(24.w),
                    if (Platform.isIOS)
                      Container(
                        height: 38.h,
                        width: 44.w,
                        padding: EdgeInsets.all(6.w),
                        decoration: BoxDecoration(
                          color: AppColors.textFieldBGColor.withOpacity(.35),
                          border: Border.all(
                              color: AppColors.black.withOpacity(.05)),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Image.asset(
                          Images.appleLogoPNG,
                          color: Colors.black,
                        ),
                      ),
                  ],
                ),
                hBox(30),
                // Website
                const Text(
                  AppStringsMeet.indusAppTxt,
                ),
                hBox(36),
                RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                        text: '${AppStringsMeet.byClickingLoginTxt}\n',
                        style: TextStyle(color: AppColors.primaryColor),
                        children: [
                          TextSpan(
                              text:AppStringsMeet.termsAndTxt ,
                              style: TextStyle(
                                  color: AppColors.primaryColor,
                                  fontWeight: FontWeight.w800,
                                  decoration: TextDecoration.underline)),
                          TextSpan(
                              text: AppStringsMeet.andTxt,
                              style: TextStyle(color: AppColors.primaryColor)),
                          TextSpan(
                              text: AppStringsMeet.privacyTxt,
                              style: TextStyle(
                                  color: AppColors.primaryColor,
                                  fontWeight: FontWeight.w800,
                                  decoration: TextDecoration.underline)),
                        ])),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCustomTextField({
    required String labelText,
    required IconData icon,
    required String hintText,
    required TextEditingController controller,
    String? Function(String?)? validator,
    GestureTapCallback? onTap,
    FocusNode? focusNode,
    Widget? suffixIcon, // Custom suffix icon passed from the page
    bool obscureText = false,
    TextStyle? hintTextStyle,
    bool isPassword = false,
  }) {
    return TextFormField(
      controller: controller,
      validator: validator,
      onTap: onTap,
      focusNode: focusNode,
      obscureText: obscureText,
      style: const TextStyle(color: Colors.black),
      decoration: InputDecoration(
        suffixIconColor: AppColors.primaryColor,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16),
        hintText: hintText,
        fillColor: AppColors.textFieldBGColor.withOpacity(.5),
        filled: true,
        hintStyle: hintTextStyle,
        suffixIcon: suffixIcon,
        floatingLabelStyle: TextStyle(color:AppColors.white),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide:
              BorderSide(color: AppColors.textFieldBorderColor, width: 1.0),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: const BorderSide(color: Colors.red, width: 1.0),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: const BorderSide(color: Colors.red, width: 1.0),
        ),
        floatingLabelBehavior: FloatingLabelBehavior.always,
      ),
    );
  }
}
