
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/constants/constants.dart';
import 'package:ir_mobile_app/controller/auth_controller.dart';
import 'package:ir_mobile_app/view/on_boarding/widgets/custom_button.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../component_library/strings/app_string_meet.dart';
import 'login_screen.dart';

class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key});

  static String route = "CreateAccountScreen";

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}
class _CreateAccountScreenState extends State<CreateAccountScreen> {
  final authController = Get.put(AuthController());
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColors.themeColor,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    AppStringsMeet.createAccTxt,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppColors.primaryColor,
                      fontSize: 30,
                      fontWeight: FontWeight.w800,
                    ),
                  ),

                  const SizedBox(height: 22),

                  // Sign In Text
                  const Text(
                    AppStringsMeet.welcomeTxt,
                    style: TextStyle(
                      color: Color(0xFF000102),
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 26),
                  Form(key: formKey,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    child:
                      Column(children: [
                        _buildCustomTextField(
                          validator: (value) {
                            if (value!.isEmpty) {
                              return AppStringsMeet.pleaseEnterNameTxt;
                            }
                            return null;
                          },
                          controller: nameController,
                          labelText: AppStringsMeet.userNameTxt,
                          hintText: AppStringsMeet.nameTxt,
                        ),
                        const SizedBox(height: 16),
                        _buildCustomTextField(controller: emailController,
              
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
                          labelText: AppStringsMeet.emailTxt,
                          hintText: AppStringsMeet.emailTxt,
                       //   icon: Icons.person,
              
                        ),
                        const SizedBox(height: 16),
              
                        Obx(()=>
                          _buildCustomTextField(controller: passwordController,
                            obscureText: authController.isregistrationPasswordObscured.value,
                            suffixIcon: IconButton(onPressed: (){
                              authController.createtogglePasswordVisibility();
                            }, icon: Icon(
                              authController.isregistrationPasswordObscured.value? Icons.visibility_off : Icons.visibility,
                            ),),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return AppStringsMeet.enterAPassTxt;
                              }
                              if (value.length < 6) {
                                return AppStringsMeet.enterASixPassTxt;
                              }
                              if (!RegExp(r'[A-Z]').hasMatch(value)) {
                                return AppStringsMeet.upCasePassTxt;
                              }
                              if (!RegExp(r'[a-z]').hasMatch(value)) {
                                return AppStringsMeet.lowCasePassTxt;
                              }
                              if (!RegExp(r'[0-9]').hasMatch(value)) {
                                return AppStringsMeet.numCasePassTxt;
                              }
                              if (!RegExp(r'[!@#\$&*~]').hasMatch(value)) {
                                return AppStringsMeet.specialCasePassTxt;
                              }
                              return null; // Return null if all validations pass
                            },
                            labelText: AppStringsMeet.passwordTxt,
                            hintText: AppStringsMeet.passwordTxt,
              
                            isPassword: true,
                          ),
                        ),
                        hBox(16),
                        Obx(()=>
                         _buildCustomTextField(validator: (value) {
                            if (value == null || value.isEmpty) {
                              return AppStringsMeet.confirmPassTxt;
                            }
                            if (value != passwordController.text) {
                              return AppStringsMeet.passNotMatchTxt;
                            }
                            return null; // Confirm password is valid
                          },
                            controller: confirmPasswordController,
                            labelText: AppStringsMeet.passwordTxt,
                            hintText: AppStringsMeet.confPassTxt,
                            obscureText:authController.isConfirmPasswordObscured.value,
                            suffixIcon: IconButton(onPressed: (){
                              authController.toggleConfirmPasswordVisibility();
                            }, icon: Icon(
                              authController.isConfirmPasswordObscured.value? Icons.visibility_off : Icons.visibility,
                            ),),
                            isPassword: true,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Obx(()=>
                           CustomButton(isLoading:authController.isLoading.value,
                            text: AppStringsMeet.signUpBtnTxt,
                            onPressed: () {
                              if(formKey.currentState!.validate()){
                                authController.userRegistration(context: context,
                                  name: nameController.text,
                                  emailId: emailController.text,
                                  password: passwordController.text,
                                );
                              }

                            },
                          ),
                        ),
                      ],),
                  ),
                  // Sign In Button
                  const SizedBox(height: 20),
                  // Create Account
                  InkWell(
                    onTap: () {
                      Navigator.pushNamed(context, LoginScreen.route);
                    },
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        AppStringsMeet.alreadyAccTxt,
                        style: TextStyle(
                            color: AppColors.primaryColor,
                            fontWeight: FontWeight.w800,
                            decoration: TextDecoration.underline),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
              
                  // Or Divider
                  const Row(
                    children: [
                      Expanded(
                        child: Divider(color: Color(0xECEBEB99)),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8.0),
                        child: Text(
                          AppStringsMeet.continueWithTxt,
                          style: TextStyle(color: Colors.black),
                        ),
                      ),
                      Expanded(
                        child: Divider(color: Color(0xECEBEB99)),
                      ),
                    ],
                  ),
                  hBox(20),
                  // Social Sign In Buttons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Container(
                        height: 38.h,
                        width: 44.w,
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: AppColors.textFieldBGColor.withOpacity(.35),
                          border:
                              Border.all(color: AppColors.black.withOpacity(.05)),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Image.asset(Images.fbLogoPNG),
                      ),
                      // wBox(24.w),

                      if (Platform.isAndroid)
                        Container(
                          height: 38.h,
                          width: 44.w,
                          padding: const EdgeInsets.all(6),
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
                          padding: const EdgeInsets.all(6),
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
                                text: AppStringsMeet.termsAndTxt ,
                                style: TextStyle(
                                    color: AppColors.primaryColor,
                                    fontWeight: FontWeight.w800,
                                    decoration: TextDecoration.underline),),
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
      ),
    );
  }

  Widget _buildCustomTextField({
    required String labelText,
  //  required IconData icon,
    required String hintText,
    TextStyle? hintTextStyle,
    bool isPassword = false,
    required TextEditingController controller,
    Widget? suffixIcon, // Custom suffix icon passed from the page
  bool obscureText=false,
    String? Function(String?)? validator,
  }) {
    return TextFormField(controller: controller,
      validator: validator,
      obscureText: obscureText,
      style: const TextStyle(color: Colors.black),
      decoration: InputDecoration(suffixIconColor: AppColors.primaryColor ,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16),
        hintText: hintText,
        fillColor: AppColors.textFieldBGColor.withOpacity(.5),
        filled: true,
        hintStyle: hintTextStyle,
        suffixIcon:  suffixIcon,
        floatingLabelStyle: const TextStyle(color: Colors.white),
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
