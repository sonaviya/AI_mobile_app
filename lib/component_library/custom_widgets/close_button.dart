import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';

class CloseButtonWidget extends StatelessWidget {
  const CloseButtonWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(100.r),
      onTap: () {
        Navigator.pop(context);
      },
      child: Container(
        height: 24.h,
        width: 24.h,
        decoration: BoxDecoration(
          border: Border.all(
            color: AppColors.primaryColor.withOpacity(0.2),
          ),
          shape: BoxShape.circle,
        ),
        child: Icon(
          Icons.close,
          color: const Color(0xFF717273),
          size: 12.r,
        ),
      ),
    );
  }
}
