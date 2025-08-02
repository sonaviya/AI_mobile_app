import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    this.keyboardType = TextInputType.text,
    required this.validator,
    super.key,
    this.hintText,
    this.labelText,
    this.obscureText = false,
    this.suffixIcon,
    this.focusNode,
    this.onSaved,
    this.onEditingComplete,
    this.controller,
    this.autofocus = false,
    this.enabled = true,
    this.onChanged,
    this.prefixIcon,
    this.onTap,
    this.minLine = 1,
    this.maxLines = 1,
    this.radius = 10,
    this.inputFormatters,
    this.fillColor = Colors.white,
    this.textInputAction = TextInputAction.next,
    this.enabledBorderColor,
    this.focusedBorderColor,
    this.readOnly = false,
    this.labelColor,
    this.textColor,
    this.hintTextStyle,
    this.width,
    this.contentPadding,
    this.prefixText,
    this.textAlign,
  });

  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final String? labelText;
  final String? hintText;
  final TextStyle? hintTextStyle;
  final bool obscureText;
  final TextInputType keyboardType;
  final FocusNode? focusNode;
  final Color? fillColor;
  final TextInputAction textInputAction;
  final String? Function(String?)? validator;
  final void Function(String?)? onSaved;
  final Color? enabledBorderColor;
  final Color? focusedBorderColor;
  final List<TextInputFormatter>? inputFormatters;
  final void Function()? onEditingComplete;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry? contentPadding;
  final void Function(String?)? onChanged;
  final TextEditingController? controller;
  final bool autofocus;
  final bool enabled;
  final int maxLines;
  final int minLine;
  final double radius;
  final bool readOnly;
  final Color? labelColor;
  final Color? textColor;
  final double? width;
  final String? prefixText;
  final TextAlign? textAlign;


  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width?.w ?? 352.w,
      child: TextFormField(
        textAlign: textAlign ?? TextAlign.center,
        onTap: onTap,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onChanged: onChanged,
        autofocus: autofocus,
        enabled: enabled,
        controller: controller,
        keyboardType: keyboardType,
        obscureText: obscureText,
        maxLines: maxLines,
        minLines: minLine,
        validator: validator,
        readOnly: readOnly,
        onSaved: onSaved,
        onEditingComplete: onEditingComplete,
        textInputAction: textInputAction,
        inputFormatters: inputFormatters,
        obscuringCharacter: '●',
        focusNode: focusNode,
        style: TextStyle(
          color: textColor ?? Colors.black,
          fontSize: 16.sp,
        ),
        cursorColor: AppColors.primaryColor,
        cursorHeight: 16.sp,
        decoration: InputDecoration(
          contentPadding: contentPadding ??
              EdgeInsets.symmetric(
                horizontal: 16.w,
              ),
          prefixIcon: prefixIcon,
          prefixText: prefixText,
          prefixStyle: TextStyle(
            color: AppColors.textLightBlackColor,
            fontSize: 24.sp,
          ),
          hintText: hintText,
          hintStyle: hintTextStyle ??
              TextStyle(
                color:AppColors.textLightBlackColor.withOpacity(0.6),
                fontSize: 12.sp,
                letterSpacing: 0.12.w,
              ),
          errorMaxLines: 2,
          filled: fillColor != null,
          fillColor: fillColor,
          suffixIconConstraints: BoxConstraints(maxHeight: 24.r),
          border: InputBorder.none,
          focusedErrorBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.red),
            borderRadius: BorderRadius.circular(radius.r),
          ),
          errorBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.red),
            borderRadius: BorderRadius.circular(radius.r),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: enabledBorderColor ?? Colors.grey),
            borderRadius: BorderRadius.circular(radius.r),
          ),
          disabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.grey),
            borderRadius: BorderRadius.circular(radius.r),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(radius.r),
            borderSide:
                BorderSide(color: focusedBorderColor ?? AppColors.primaryColor),
          ),
          suffixIcon: suffixIcon,
        ),
      ),
    );
  }
}
