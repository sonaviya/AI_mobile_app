import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../component_library/colors/app_colors.dart';
import '../../../component_library/custom_widgets/custom_text_field/custom_text.dart';

class CustomTextFormFieldWithLabel extends StatelessWidget {
  final String? label;
  final String? hintText;
  final TextInputType keyboardType;
  final int maxLines;
  final Widget? prefixIcon;
  final bool isRequired;

  const CustomTextFormFieldWithLabel({
    Key? key,
    this.label,
    this.hintText,
    this.keyboardType = TextInputType.text,
    this.maxLines = 1,
    this.prefixIcon,
    this.isRequired = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CustomText(
                title: label,
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                textColor: AppColors.textLightBlackColor,
              ),
              if (isRequired)
                CustomText(
                  title: '*',
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  textColor: AppColors.red,
                ),
            ],
          ),
          SizedBox(height: 5.sp),
          TextFormField(
            decoration: InputDecoration(
              fillColor: AppColors.lightWhite,
              filled: true,
              prefixIcon: prefixIcon != null
                  ? Padding(
                padding: const EdgeInsets.all(5),
                child: prefixIcon,
              )
                  : null,
              hintText: hintText,
              hintStyle: TextStyle(
                color: const Color(0xFF5F6368),
                fontSize: 14.sp,
                fontWeight: FontWeight.w400
              ),
              floatingLabelBehavior: FloatingLabelBehavior.never,
              contentPadding:
              EdgeInsets.symmetric(vertical: 12.0.h, horizontal: 16.0.w),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.0.r),
                borderSide: BorderSide(
                  color: AppColors.black.withOpacity(0.1),
                  width: 1.0,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.0.r),
                borderSide: BorderSide(
                  color: AppColors.black.withOpacity(0.1),
                  width: 1.0,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.0.r),
                borderSide: BorderSide(
                  color: AppColors.black.withOpacity(0.1),
                  width: 1.0,
                ),
              ),
            ),
            keyboardType: keyboardType,
            maxLines: maxLines,
          ),
        ],
      ),
    );
  }
}
