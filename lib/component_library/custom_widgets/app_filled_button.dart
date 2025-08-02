import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';

class AppFilledButton extends StatelessWidget {
  const AppFilledButton({
    super.key,
    required this.onTap,
    required this.title,
    this.height,
    this.width,
    this.radius,
    this.textSize,
    this.color, // Nullable background color (defaults to primary color)
    this.textColor,
    this.boxShadow,
    this.fontWeight,
    this.border, // Nullable border
  });

  final VoidCallback onTap;
  final String title;
  final double? radius;
  final double? width;
  final double? height;
  final double? textSize;
  final Color? color; // Background color (nullable, defaults to primary color)
  final Color? textColor;
  final List<BoxShadow>? boxShadow;
  final Border? border; // Border (nullable)
  final FontWeight? fontWeight;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(radius?.r ?? 100.r),
      child: Container(
        alignment: Alignment.center,
        width: width,
        height: height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(radius?.r ?? 100.r),
          color: color ?? AppColors.primaryColor, // Default to primary color
          boxShadow: boxShadow ?? [],
          border: border, // Apply border only if provided
        ),
        child: Text(
          title,
          style: TextStyle(
            fontWeight: fontWeight ??FontWeight.w500,
            fontSize: textSize?.sp ?? 10.sp,
            color: textColor ?? AppColors.white,
          ),
        ),
      ),
    );
  }
}