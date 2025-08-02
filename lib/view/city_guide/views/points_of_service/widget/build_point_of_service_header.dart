import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../component_library/colors/app_colors.dart';

class BuildPointOfServiceHeader extends StatelessWidget {
  const BuildPointOfServiceHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          InkWell(
            onTap: () {
              Navigator.pop(context);
            },
            child: Icon(
              Icons.arrow_back_ios_new_rounded,
              size: 20.r,
            ),
          ),
          Text(
            'Available Activities',
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.textLightBlackColor.withOpacity(0.8),
            ),
          ),
          SizedBox(
            height: 20.h,
            width: 20.h,
          )
        ],
      ),
    );
  }
}
