import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';

class TagWidget extends StatelessWidget {
  const TagWidget({required this.text, super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          text,
          style: TextStyle(
            fontSize: 14.sp,
            color: AppColors.jobNavTextColor,
            letterSpacing: 0.2.w,
            fontWeight: FontWeight.w400,
          ),
        ),5.wb,
        Container(height: 12.h,width: 2.w,
          decoration: BoxDecoration(
            color: AppColors.jobNavTextColor.withOpacity(0.2),

          ),

        )
      ],
    );
  }
}
