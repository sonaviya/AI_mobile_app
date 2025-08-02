import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../component_library/colors/app_colors.dart';
import '../../../../component_library/assets_names/images_names.dart';

class BuildSchoolHeader extends StatelessWidget {
  const BuildSchoolHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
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
          'Find Schools',
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textLightBlackColor.withOpacity(0.8),
          ),
        ),
        Image.asset(Images.searchSchoolImg, height: 40.h, width: 40.w),
      ],
    );
  }
}
