import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/assets_names/images_names.dart';
import 'package:ir_mobile_app/component_library/colors/app_colors.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/custom_text_field/custom_text.dart';
import 'package:ir_mobile_app/component_library/custom_widgets/image_components/image_display_widget.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';
import '../../../on_boarding/widgets/custom_button.dart';

class BuildFundsCard extends StatelessWidget {
  final String title;
  final int availableFunds;

  const BuildFundsCard(
      {super.key, required this.title, required this.availableFunds});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 20.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.r),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                ImageDisplayWidget(
                  width: 80.sp,
                  height: 80.sp,
                  imagePath: Images.under_graduate,
                  // Replace with your asset
                  fitType: BoxFit.cover,
                  type: "Asset",
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      CustomText(
                        title: title,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        textColor: AppColors.textLightBlackColor,
                      ),
                      8.hb,
                      CustomText(
                        title: "$availableFunds funds available",
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        textColor: const Color(0xFF5F6368),
                      ),
                      SizedBox(height: 10.h),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ContinuingEducationCard extends StatelessWidget {
  final String title;
  final String description;

  const ContinuingEducationCard(
      {super.key, required this.title, required this.description});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 20.h),
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(100.r),
                  child: ImageDisplayWidget(
                    width: 80.sp,
                    height: 80.sp,
                    imagePath: Images.under_graduate,
                    // Replace with your asset
                    fitType: BoxFit.cover,
                    type: "Asset",
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      CustomText(
                        title: title,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w700,
                        textColor: AppColors.textLightBlackColor,
                      ),
                      SizedBox(height: 10.h),
                      CustomText(
                        title: description,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        textColor:
                            AppColors.textLightBlackColor.withOpacity(0.6),
                      ),
                      SizedBox(height: 10.h),
                      SizedBox(
                        width: 100.sp,
                        height: 40.sp,
                        child: CustomButton(
                          borderRadiusValue: 20.0,
                          backgroundColors: AppColors.textLightBlackColor1,
                          text: 'Visit website',
                          textColor: AppColors.white,
                          borderColor: AppColors.textLightBlackColor1,
                          onPressed: () {},
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
