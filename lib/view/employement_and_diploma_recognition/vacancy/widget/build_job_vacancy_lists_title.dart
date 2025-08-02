import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../component_library/colors/app_colors.dart';
import '../../../../component_library/custom_widgets/custom_text_field/custom_text.dart';

class BuildJobVacancyListsTitle extends StatelessWidget {
  final String? title;
  final Function()? onTap;
  final Color? textColor;
  const BuildJobVacancyListsTitle({super.key,this.title,this.onTap,this.textColor});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 10.h, bottom: 10.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CustomText(
            title: title,
            fontSize: 18.sp,
            textColor: textColor ??AppColors.white,
            fontWeight: FontWeight.w600,
          ),
          InkWell(
            onTap: onTap,
            child: CustomText(
              title: 'View All',
              fontSize: 14.sp,
              textColor: textColor ??AppColors.white,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
