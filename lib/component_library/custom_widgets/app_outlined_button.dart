import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';

class AppOutlinedButton extends StatelessWidget {
  const AppOutlinedButton({
    super.key,
    required this.onTap,
    required this.title,
    this.height,
    this.width,
    this.radius,
    this.textSize,
    this.color,
  });

  final VoidCallback onTap;
  final String title;
  final double? radius;
  final double? width;
  final double? height;
  final double? textSize;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radius?.r ?? 8.r),
        ),
        maximumSize: Size(width?.w ?? 315.r, height?.h ?? 40.h),
        minimumSize: Size(width?.w ?? 315.r, height?.h ?? 40.h),
        side: BorderSide(
            color: color ?? AppColors.primaryColor), // Set border color to red
      ),
      onPressed: onTap,
      child: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.w400,
          fontSize: textSize?.sp ?? 10.sp,
          color: color ?? AppColors.primaryColor,
        ),
      ),
    );
  }
}
