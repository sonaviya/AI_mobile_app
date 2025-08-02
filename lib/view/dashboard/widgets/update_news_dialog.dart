import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ir_mobile_app/component_library/utils/extensions/num.dart';

import '../../../component_library/assets_names/images_names.dart';
import '../../../component_library/colors/app_colors.dart';
import '../../../component_library/custom_widgets/custom_text_field/custom_text.dart';

class UpdateNewsDialog extends StatelessWidget {
  const UpdateNewsDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 13.w, vertical: 80.h),
      child: Material(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Top header
              Container(
                height: 45.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16.r),
                    topRight: Radius.circular(16.r),
                  ),
                  color: const Color(0xFF0D1F51),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomText(
                        title: 'News',
                        fontWeight: FontWeight.w700,
                        textColor: AppColors.white,
                        fontSize: 12.sp,
                      ),
                      InkWell(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Icon(
                          Icons.close,
                          color: AppColors.white,
                          size: 16.h,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // Content Section
              Image.asset(Images.dashboardImg),
              12.hb,
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomText(
                      title: 'Quebec',
                      fontWeight: FontWeight.w400,
                      textColor: AppColors.primaryColorTemp,
                      fontSize: 12.sp,
                    ),
                    Image.asset(
                      Images.shareImg,
                      height: 24.h,
                      width: 24.w,
                    ),
                  ],
                ),
              ),
              12.hb,
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      title: 'Find the right way in immigration',
                      fontWeight: FontWeight.w600,
                      textColor: AppColors.primaryColorTemp,
                      fontSize: 18.sp,
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 8.0.h),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Image.asset(
                                Images.scheduleImg,
                                height: 10.h,
                                width: 10.w,
                              ),
                              CustomText(
                                title: 'Quebec',
                                fontWeight: FontWeight.w400,
                                textColor: AppColors.primaryColorTemp,
                                fontSize: 7.sp,
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Image.asset(
                                Images.bookIconImg,
                                height: 10.h,
                                width: 10.w,
                                color: Colors.black,
                              ),
                              CustomText(
                                title: '1 min',
                                fontWeight: FontWeight.w400,
                                textColor: AppColors.primaryColorTemp,
                                fontSize: 7.sp,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 20.h),
                      child: CustomText(
                        title:
                            "As Quebec continues to be a beacon of opportunity for skilled workers and immigrants, understanding the province's unique immigration process is essential for those looking to establish a new life here.",
                        fontWeight: FontWeight.w700,
                        textColor: AppColors.primaryColorTemp,
                        fontSize: 12.sp,
                      ),
                    ),
                    CustomText(
                      title: "The importance of guidance",
                      fontWeight: FontWeight.w700,
                      textColor: AppColors.primaryColorTemp,
                      fontSize: 12.sp,
                    ),
                    8.hb,
                    CustomText(
                      title:
                          "As Quebec continues to be a beacon of opportunity for skilled workers and immigrants, understanding the province's unique immigration process is essential for those looking to establish a new life here.",
                      fontWeight: FontWeight.w400,
                      textColor: AppColors.primaryColorTemp,
                      fontSize: 12.sp,
                    ),
                    16.hb,
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
