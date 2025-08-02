import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';

import '../../../component_library/assets_names/images_names.dart';
import '../../../component_library/colors/app_colors.dart';
import '../../../component_library/custom_widgets/app_filled_button.dart';

class ResumeBottomSheet extends StatelessWidget {
  const ResumeBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                  child: Image.asset(Images.fileUploadImg,
                      height: 40.h, width: 40.w)),
              6.hb,
              Text(
                "Resume",
                style: TextStyle(
                    color: Color(0xFF2B2B2C),
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500),
              ),
              12.hb,
              _fileTile(
                  "Rachel_Amanda_CV.pdf", "Uploaded 20 August 2024, 20:40"),
              12.hb,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Supported file: pdf ",
                    style: TextStyle(
                        color: AppColors.introTextColor.withOpacity(0.6),
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w300),
                  ),
                  Text(
                    "Maximum size: 100MB",
                    style: TextStyle(
                        color: AppColors.introTextColor.withOpacity(0.6),
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w300),
                  ),
                ],
              ),
              12.hb,
              Text(
                "Motivation Letter",
                style: TextStyle(
                    color: Color(0xFF2B2B2C),
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500),
              ),
              12.hb,
              _fileTile(
                  "Rachel_Amanda_CV.pdf", "Uploaded 20 August 2024, 20:40"),
              12.hb,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Supported file: pdf ",
                    style: TextStyle(
                        color: AppColors.introTextColor.withOpacity(0.6),
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w300),
                  ),
                  Text(
                    "Maximum size: 100MB",
                    style: TextStyle(
                        color: AppColors.introTextColor.withOpacity(0.6),
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w300),
                  ),
                ],
              ),
            ],
          ),
        ),
        12.hb,
        const Divider(
          thickness: 1,
        ),
        16.hb,
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: AppFilledButton(
            color: const Color(0xFF0D1F51),
            height: 40.h,
            radius: 8.r,
            onTap: () {},
            title: "Save",
            textSize: 12.sp,
            textColor: AppColors.white,
          ),
        ),
        20.hb,
      ],
    );
  }

  Widget _fileTile(String fileName, String uploadDate) {
    return DottedBorder(
      color: const Color(0xFF0D1F51),
      strokeWidth: 1,
      dashPattern: const [6, 3],
      borderType: BorderType.RRect,
      radius: Radius.circular(16.r),
      child: Container(
        width: double.infinity,
        color: const Color(0xFFFFBD59).withOpacity(0.03),
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        child: Padding(
          padding: EdgeInsets.all(24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Center(
                child: Text(
                  fileName,
                  style: TextStyle(
                      color: AppColors.introTextColor,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500),
                ),
              ),
              8.hb,
              Center(
                child: Text(
                  uploadDate,
                  style: TextStyle(
                      color: AppColors.introTextColor.withOpacity(0.6),
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w300),
                ),
              ),
              8.hb,
              InkWell(
                  onTap: () {},
                  child: Center(
                      child: Image.asset(Images.delete,
                          height: 20.h, width: 20.w))),
            ],
          ),
        ),
      ),
    );
  }
}
