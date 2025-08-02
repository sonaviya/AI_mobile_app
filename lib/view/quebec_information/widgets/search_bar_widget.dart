import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/custom_text_field/custom_text_form_field.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';

class SearchBarWidget extends StatelessWidget {
  const SearchBarWidget({
    this.hintText,
    this.mainAxisAlignment,
    super.key,
  });

  final String? hintText;
  final MainAxisAlignment? mainAxisAlignment;

  @override
  Widget build(BuildContext context) {
    return CustomTextFormField(
      keyboardType: TextInputType.text,
      validator: (v) {
        return null;
      },
      fillColor: AppColors.white.withOpacity(0.6),
      enabledBorderColor: AppColors.black.withOpacity(0.2),
      radius: 100.r,
      contentPadding: EdgeInsets.only(bottom: 42.h),
      prefixIcon: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 5.w),
          child: Row(
            mainAxisAlignment: mainAxisAlignment ?? MainAxisAlignment.center,
            children: [
              // Text(
              //   '⌕ ',
              //   style: TextStyle(
              //     fontSize: 24,
              //     color: const Color(0xff090C22).withOpacity(0.4),
              //   ),
              // ),
              // Icon(Icons.search, color: const Color(0xff090C22).withOpacity(0.6)),
              8.wb,
              Image.asset(
                Images.searchPng,
                height: 19.h,
                width: 19.w,
              ),
              8.wb,
              Text(
                hintText ?? 'Search job here....',
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                  color: AppColors.jobSearchTextColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
